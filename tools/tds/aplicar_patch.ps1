<#
  Aplica patch (.PTM) no RPO do Protheus LOCAL pelo TDS-LS CLI (advpls.exe).
  Uso: .\aplicar_patch.ps1 -Patch C:\caminho\arquivo.ptm [-AplicarAntigos] [-TimeoutSeg 1800]
  Altera o RPO: use só com autorização do Robson.
#>
param(
  [Parameter(Mandatory)][string]$Patch,
  [switch]$AplicarAntigos,
  [int]$TimeoutSeg = 1800
)
$ErrorActionPreference = 'Stop'
$aqui   = Split-Path -Parent $MyInvocation.MyCommand.Path
$auth   = Join-Path $aqui 'auth.ini'
$logDir = Join-Path $aqui 'logs'
New-Item -ItemType Directory -Force $logDir | Out-Null
$advpls = Get-ChildItem "$env:USERPROFILE\.vscode\extensions\totvs.tds-vscode-*\node_modules\@totvs\tds-ls\bin\windows\advpls.exe" |
          Sort-Object FullName -Descending | Select-Object -First 1
$Patch  = (Resolve-Path $Patch).Path
$stamp  = Get-Date -Format 'yyyyMMdd_HHmmss'
$log    = Join-Path $logDir "patch_$stamp.log"
$tmp    = Join-Path $env:TEMP "tds_patch_$stamp.ini"

$ini = @"
[user]
showConsoleOutput=true
logToFile=$log
$(Get-Content $auth -Raw)
[patchApply]
action=patchApply
patchFile=$Patch
localPatch=True
validatePatch=False
applyOldProgram=$(if ($AplicarAntigos) { 'True' } else { 'False' })
[logoff]
action=logoff
"@
try {
  Set-Content -Path $tmp -Value $ini -Encoding ASCII
  $p = Start-Process -FilePath $advpls.FullName -ArgumentList @('cli', "`"$tmp`"") -NoNewWindow -PassThru
  if (-not $p.WaitForExit($TimeoutSeg * 1000)) { $p.Kill(); Write-Host "TIMEOUT ($TimeoutSeg s)"; $rc = 99 } else { $rc = $p.ExitCode }
} finally { Remove-Item $tmp -Force -ErrorAction SilentlyContinue }
if (Test-Path $log) { Get-Content $log | Where-Object { $_ -notmatch 'psw|password|senha' } | Select-Object -Last 40 }
Write-Host "Log: $log`nCodigo de saida: $rc"
exit $rc
