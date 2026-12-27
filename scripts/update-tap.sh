#!/usr/bin/env bash
set -euo pipefail

REPO="FilebrowserNext/filebrowserNEXT"
echo "Checking latest release of ${REPO}..."

TOKEN="${GITHUB_TOKEN:-${GH_TOKEN:-}}"
CURL_HEADERS=(
  -H "Accept: application/vnd.github+json"
  -H "X-GitHub-Api-Version: 2022-11-28"
  -H "User-Agent: FilebrowserNext-homebrew-tap"
)
if [[ -n "${TOKEN}" ]]; then
  CURL_HEADERS+=(-H "Authorization: Bearer ${TOKEN}")
fi

API_URL="https://api.github.com/repos/${REPO}/releases/latest"
RESPONSE=$(curl -sSL --retry 3 --retry-delay 2 -w $'\n%{http_code}' "${CURL_HEADERS[@]}" "${API_URL}")
HTTP_CODE="${RESPONSE##*$'\n'}"
BODY="${RESPONSE%$'\n'*}"

if [[ "${HTTP_CODE}" != "200" ]]; then
  API_MSG=$(printf '%s' "${BODY}" | python3 -c "import sys, json
try:
    print(json.load(sys.stdin).get('message', ''))
except Exception:
    pass")
  echo "Error: GitHub API returned HTTP ${HTTP_CODE}${API_MSG:+ (${API_MSG})}." >&2
  exit 1
fi

LATEST_TAG=$(printf '%s' "${BODY}" | python3 -c "import sys, json; print(json.load(sys.stdin).get('tag_name', ''))")

if [[ -z "${LATEST_TAG}" ]]; then
  echo "Error: unable to determine latest release tag." >&2
  exit 1
fi

VERSION="${LATEST_TAG#v}"
echo "Latest release: ${LATEST_TAG} (version: ${VERSION})"

CURRENT_VERSION=$(grep -E '^\s*version\s+"' Formula/filebrowser.rb | head -n1 | sed -E 's/.*version "([^"]+)".*/\1/')
echo "Current Homebrew tap version: ${CURRENT_VERSION}"

if [[ "${CURRENT_VERSION}" == "${VERSION}" ]]; then
  echo "Homebrew tap is already up to date with version ${VERSION}."
  exit 0
fi

echo "Fetching checksums.txt from release ${LATEST_TAG}..."
CHECKSUMS_URL="https://github.com/${REPO}/releases/download/${LATEST_TAG}/checksums.txt"
CHECKSUMS=$(curl -fsSL --retry 3 --retry-delay 2 "${CHECKSUMS_URL}")

DARWIN_AMD64_SHA=$(echo "${CHECKSUMS}" | grep "filebrowser-darwin-amd64.tar.gz" | awk '{print $1}')
DARWIN_ARM64_SHA=$(echo "${CHECKSUMS}" | grep "filebrowser-darwin-arm64.tar.gz" | awk '{print $1}')
LINUX_AMD64_SHA=$(echo "${CHECKSUMS}" | grep "filebrowser-linux-amd64.tar.gz" | awk '{print $1}')
LINUX_ARM64_SHA=$(echo "${CHECKSUMS}" | grep "filebrowser-linux-arm64.tar.gz" | awk '{print $1}')

for sha in "${DARWIN_AMD64_SHA}" "${DARWIN_ARM64_SHA}" "${LINUX_AMD64_SHA}" "${LINUX_ARM64_SHA}"; do
  if [[ ${#sha} -ne 64 ]]; then
    echo "Error: invalid SHA256 length for one or more archives: ${sha}"
    exit 1
  fi
done

echo "Updating Formula/filebrowser.rb..."
cat << EOF > Formula/filebrowser.rb
class Filebrowser < Formula
  desc "Modern, secure, and self-hosted web-based file manager"
  homepage "https://github.com/FilebrowserNext/filebrowserNEXT"
  version "${VERSION}"
  license "PolyForm-Noncommercial-1.0.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-darwin-amd64.tar.gz"
      sha256 "${DARWIN_AMD64_SHA}"
    else
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-darwin-arm64.tar.gz"
      sha256 "${DARWIN_ARM64_SHA}"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-linux-amd64.tar.gz"
      sha256 "${LINUX_AMD64_SHA}"
    else
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-linux-arm64.tar.gz"
      sha256 "${LINUX_ARM64_SHA}"
    end
  end

  def install
    bin.install "filebrowser"
  end

  def caveats
    <<~EOS
      On first start, File Browser Next generates a random password for the
      "admin" account and prints it once in its output. Keep it, then change
      it in the settings.
    EOS
  end

  test do
    system bin/"filebrowser", "version"
  end
end
EOF

echo "Formula updated to version ${VERSION}."
