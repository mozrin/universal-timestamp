# Universal Timestamp PowerShell Wrapper

A PowerShell wrapper for the Universal Timestamp library.

## Requirements

- Windows 10/11 or PowerShell Core on Linux/macOS
- `uts-cli.exe` (built from `src/cli/uts_cli.c`)

## Setup

1. Build the library and CLI:
   - If you have MinGW/MSYS2: `make build_c` (in root) and `compile.bat` (in this dir)
   - If you have MSVC: Run `compile.bat` from Developer Command Prompt
2. From this directory, load the script inside a module:

```powershell
New-Module -Name UniversalTimestamp -ScriptBlock {
    . ./universal_timestamp.ps1
} | Import-Module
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

The bundled test currently fails when importing the script directly on
PowerShell 7.4.22. See [issue 14](https://github.com/mozrin/universal_timestamp/issues/14).
Use the example above to check that the input and output strings match.

by-dolly
