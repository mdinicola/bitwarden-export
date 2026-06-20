[CmdletBinding()]
param (
    [string]$Username
)

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true

$items = bw list items | ConvertFrom-Json

if (-not [string]::IsNullOrWhiteSpace($Username)) {
    $items = $items | Where-Object { $_.login.username -eq $Username}
}

$itemsToExport = $items | Select-Object `
    name,
    @{Name="username";Expression={$_.login.username}},
    @{Name="uri";Expression={$_.login.uris[0].uri}} 

 
$itemsToExport