# bitwarden-export
This repository contains scripts to export data from Bitwarden to console, csv, or json files.

# Prerequisites

- Windows 10/11
- Powershell 7
    - `winget install Microsoft.PowerShell`
- Bitwarden CLI
    - `winget install Bitwarden.CLI`

# Authentication

Before running the scripts below, login to Bitwarden using the CLI

Run `bw login` and follow the prompts

Once authenticated, copy the session token from the output and set the BW_SESSION environment variable

`$env:BW_SESSION="{your-session-token}"`

# Security

By default the scripts will automatically logout of the CLI and clear the BW_SESSION environment variable.

If you want to skip the logout step, add the `-KeepSession` parameter when running the script

Note: Passwords are NOT exported

Reminder: Delete any outputted files when you are done with them to reduce risk of accidental exposure

# Scripts

## export-usernames.ps1

Exports usernames from Bitwarden to a csv or json file.  Useful for organizing a move to a new email address.

### Parameters

All parameters are optional

- `-Username`: Filter results by a specific username.  Wildcards not supported
    - Default: all user entries are returned
- `-Format`: csv or json
- `-FilePath`: File path for writing the csv or json output file
    - Default: `output\usernames_{timestamp}.{csv|json}`
- `-KeepSession`: Skips logout on script exit


### Usage Examples

- `.\export-usernames.ps1`
- `.\export-usernames.ps1 -Username myuser@gmail.com -Format csv`
- `.\export-usernames.ps1 -KeepSession`