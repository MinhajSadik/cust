# cust

Public macOS builds of CustCLI. This repository publishes the program. It does not contain the source.

The current release is [v0.1.0](https://github.com/MinhajSadik/cust/releases/tag/v0.1.0).

## Install

Download the file for your Mac, plus `SHA256SUMS`, into one folder.

Apple silicon:

```sh
curl -L -o cust-aarch64-apple-darwin https://github.com/MinhajSadik/cust/releases/download/v0.1.0/cust-aarch64-apple-darwin
curl -L -o SHA256SUMS https://github.com/MinhajSadik/cust/releases/download/v0.1.0/SHA256SUMS
grep cust-aarch64-apple-darwin SHA256SUMS | shasum -a 256 -c
chmod +x cust-aarch64-apple-darwin
mv cust-aarch64-apple-darwin cust
```

Intel:

```sh
curl -L -o cust-x86_64-apple-darwin https://github.com/MinhajSadik/cust/releases/download/v0.1.0/cust-x86_64-apple-darwin
curl -L -o SHA256SUMS https://github.com/MinhajSadik/cust/releases/download/v0.1.0/SHA256SUMS
grep cust-x86_64-apple-darwin SHA256SUMS | shasum -a 256 -c
chmod +x cust-x86_64-apple-darwin
mv cust-x86_64-apple-darwin cust
```

`cust scan` walks this Mac and lists cleanup-ready items. `cust scan /some/folder` limits the walk to that folder. This build reads metadata only. It does not delete or move files.

macOS may warn before opening these builds because they are not notarized.
