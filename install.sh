#!/usr/bin/env bash
set -euo pipefail

version="${CUST_VERSION:-v0.1.0}"
base="https://github.com/MinhajSadik/cust/releases/download/${version}"
dest="${CUST_INSTALL_DIR:-${HOME}/.local/bin}"

os="$(uname -s)"
case "${os}" in
  Darwin) ;;
  Linux)
    echo "cust: CustCLI runs on macOS. This release has no Linux build." >&2
    exit 1
    ;;
  *)
    echo "cust: CustCLI runs on macOS. This release has no build for ${os}." >&2
    exit 1
    ;;
esac

case "$(uname -m)" in
  arm64 | aarch64) asset="cust-aarch64-apple-darwin" ;;
  x86_64) asset="cust-x86_64-apple-darwin" ;;
  *)
    echo "cust: unsupported Mac architecture: $(uname -m)" >&2
    exit 1
    ;;
esac

workdir="$(mktemp -d)"
trap 'rm -rf "${workdir}"' EXIT

curl -fsSL "${base}/${asset}" -o "${workdir}/${asset}"
curl -fsSL "${base}/SHA256SUMS" -o "${workdir}/SHA256SUMS"
expected="$(awk -v name="${asset}" '$2 == name { print $1 }' "${workdir}/SHA256SUMS")"
actual="$(shasum -a 256 "${workdir}/${asset}" | awk '{ print $1 }')"
if [[ -z "${expected}" || "${expected}" != "${actual}" ]]; then
  echo "cust: checksum did not match ${asset}" >&2
  exit 1
fi

mkdir -p "${dest}"
install -m 755 "${workdir}/${asset}" "${dest}/cust"

echo "Installed ${dest}/cust"
if [[ ":${PATH}:" != *":${dest}:"* ]]; then
  echo "Add ${dest} to PATH, then open a new terminal:"
  echo "  export PATH=\"${dest}:\$PATH\""
fi
"${dest}/cust" version
