[CmdletBinding()]
param(
    [Parameter(Mandatory=$true)][string]$GameDir,
    [ValidatePattern('^[0-9A-Fa-f]{64}$')][string]$Data3Sha256,
    [ValidatePattern('^[0-9A-Fa-f]{64}$')][string]$PatchedIniSha256,
    [string]$StateRoot=''
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'lib\KazikluSavePath.Core.ps1')
if ([string]::IsNullOrWhiteSpace($StateRoot)) { $StateRoot = Get-KazikluDefaultStateRoot }
$bindings = Get-KazikluPackageParameters $GameDir $Data3Sha256 $PatchedIniSha256
$result = Invoke-KazikluWithGameLock $GameDir {
    Invoke-KazikluVerify -GameDir $GameDir -PackageRoot $PSScriptRoot -StateRoot $StateRoot @bindings
}
Write-Host '원본 게임 파일, 한국어 패치 및 백업을 확인했습니다.'
Write-Host "백업 상태: $($result.BackupDir)"
