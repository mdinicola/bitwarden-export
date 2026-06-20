[CmdletBinding()]
param (
    [string]$Username,

    [ValidateSet('csv', 'json')]
    [string]$Format,
    
    [string]$FilePath,
    
    [switch]$KeepSession
)

# stop on error
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true

try {
    # get list of items from bitwarden
    $items = bw list items | ConvertFrom-Json

    # filter by username if parameter is provided
    if (-not [string]::IsNullOrWhiteSpace($Username)) {
        $items = $items | Where-Object { $_.login.username -eq $Username}
    }

    # select only name, username, uri fields
    # DO NOT EXPORT PASSWORDS
    $itemsToExport = $items | Select-Object `
        name,
        @{Name="username";Expression={$_.login.username}},
        @{Name="uri";Expression={$_.login.uris[0].uri}} 

    # Export to a file if Format parameter provided
    if (-not [string]::IsNullOrWhiteSpace($Format)) {
        Write-Host "Format $Format selected"
        $timestamp = Get-Date -Format "yyyy-MM-dd_HHmmss"

        if ([string]::IsNullOrWhiteSpace($FilePath)) {
            $FilePath = "$PSScriptRoot\\output\\usernames_$timestamp"
        }

        if ($Format -eq "csv") {
            # add csv extension if FilePath has no extension
            if (-not [System.IO.Path]::HasExtension($FilePath)) {
                $FilePath = "$FilePath.csv"
            }
            $itemsToExport | Export-Csv "$FilePath" -NoTypeInformation
        }
        elseif ($Format -eq "json") {
            # add csv extension if FilePath has no extension
            if (-not [System.IO.Path]::HasExtension($FilePath)) {
                $FilePath = "$FilePath.json"
            }
            $itemsToExport | ConvertTo-Json | Out-File -FilePath "$FilePath"
        }
        Write-Host "Usernames successfully exported to $FilePath"
    }
    else {
        # display items in console
        $itemsToExport | Out-Host
    }
}
finally {
    if (-not $KeepSession) {
        Write-Host "Logging out of BitWarden"
        $env:BW_SESSION = $null
        bw lock
    }
    else {
        Write-Host "Skipping logout.  BitWarden session remains active"
    }
}