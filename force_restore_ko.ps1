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
    Invoke-KazikluRestore -GameDir $GameDir -PackageRoot $PSScriptRoot -StateRoot $StateRoot @bindings -Force
}
Write-Host '백업의 원본 설정과 해당 영문판의 파일 구성을 복원했습니다.'
Write-Host "보존된 백업 기록: $($result.BackupDir)"
