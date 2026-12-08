[CmdletBinding()]
param(
    [Parameter(Mandatory=$true)][string]$GameDir,
    [string]$Data3Path=(Join-Path $PSScriptRoot 'files\data3.dat'),
    [ValidatePattern('^[0-9A-Fa-f]{64}$')][string]$Data3Sha256,
    [string]$PatchedIniPath=(Join-Path $PSScriptRoot 'files\malie.ini'),
    [ValidatePattern('^[0-9A-Fa-f]{64}$')][string]$PatchedIniSha256,
    [string]$StateRoot=''
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'lib\KazikluSavePath.Core.ps1')
if ([string]::IsNullOrWhiteSpace($StateRoot)) { $StateRoot = Get-KazikluDefaultStateRoot }
$bindings = Get-KazikluPackageParameters $GameDir $Data3Sha256 $PatchedIniSha256
$result = Invoke-KazikluWithGameLock $GameDir {
    Invoke-KazikluInstall -GameDir $GameDir -PackageRoot $PSScriptRoot -StateRoot $StateRoot -Data3Path $Data3Path -PatchedIniPath $PatchedIniPath @bindings
}
Write-Host '카지클 베이 한국어 패치 1.0.3을 설치했습니다.'
Write-Host "원본 malie.ini 백업: $($result.BackupDir)"
