# Universal Timestamp PowerShell Wrapper

A PowerShell wrapper for the Universal Timestamp library.

## Requirements

- Windows 10/11 or PowerShell Core on Linux/macOS
- The `uts-cli` executable built from `src/cli/uts_cli.c`

## Setup

1. Build the library and CLI:
   - If you have MinGW/MSYS2: `make build_c` (in root) and `compile.bat` (in this dir)
   - If you have MSVC: Run `compile.bat` from Developer Command Prompt
   - On Linux, run `make build_bash` and set `$env:UTS_CLI_PATH = (Resolve-Path ./wrappers/bash/uts-cli).Path` from the repository root before entering this directory.
2. From this directory, import the script directly:

```powershell
Import-Module ./universal_timestamp.ps1 -Force
```

## Usage

```powershell
# Get current time
$Now = Get-UtNow
Write-Host "Now: $Now"

# Parse string
$Nanos = ConvertFrom-UtIsoString "2024-01-01T00:00:00Z"

# Format nanos
$Str = ConvertTo-UtIsoString $Nanos
```

## Testing

Run `./test_pwsh.ps1` in this directory to verify direct import, both clock
commands and round trips at the signed nanosecond limits.

by-dolly
