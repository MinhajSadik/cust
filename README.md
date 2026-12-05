# cust

Public macOS builds of CustCLI. This repository publishes the program. It does not contain the source.

## Install

macOS:

```sh
curl -fsSL https://raw.githubusercontent.com/MinhajSadik/cust/main/install.sh | bash
```

Open a new terminal, then run `cust scan`.

Linux uses that same command. This release has no Linux build, so the installer stops and says so.

Windows PowerShell:

```powershell
irm https://raw.githubusercontent.com/MinhajSadik/cust/main/install.ps1 | iex
```

This release has no Windows build, so the installer stops and says so.

The current files are on [v0.1.0](https://github.com/MinhajSadik/cust/releases/tag/v0.1.0). `cust scan` walks this Mac and lists cleanup-ready items. `cust scan /some/folder` limits the walk to that folder. This build reads metadata only. It does not delete or move files.

macOS may warn before opening these builds because they are not notarized.
