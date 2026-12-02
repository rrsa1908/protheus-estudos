<#
  Compila fontes ADVPL/TLPP no RPO do Protheus LOCAL usando o TDS-LS CLI (advpls.exe).

  Uso:
    .\compilar.ps1 -SoAutenticar                      # testa a conexao (nao altera o RPO)
    .\compilar.ps1 -Fonte C:\caminho\FONTE.prw        # compila 1 ou mais fontes (altera o RPO)
    .\compilar.ps1 -Fonte a.prw,b.tlpp -Recompilar

  A senha fica em auth.ini (preenchida pelo Robson). Este script so concatena o arquivo,
  sem exibir o conteudo, e apaga o script temporario ao final.
#>
param(
  [string[]]$Fonte,
  [switch]$SoAutenticar,
  [switch]$Recompilar,
  [int]$TimeoutSeg = 180
)

$ErrorActionPreference = 'Stop'
$aqui     = Split-Path -Parent $MyInvocation.MyCommand.Path
$auth     = Join-Path $aqui 'auth.ini'
$includes = 'C:\TOTVS\Erp\Protheus\include'
$logDir   = Join-Path $aqui 'logs'
New-Item -ItemType Directory -Force $logDir | Out-Null

$advpls = Get-ChildItem "$env:USERPROFILE\.vscode\extensions\totvs.tds-vscode-*\node_modules\@totvs\tds-ls\bin\windows\advpls.exe" |
          Sort-Object FullName -Descending | Select-Object -First 1
if (-not $advpls) { throw 'advpls.exe nao encontrado (extensao TOTVS Developer Studio).' }
if (-not (Test-Path $auth)) { throw "Arquivo de autenticacao nao encontrado: $auth" }

if (-not $SoAutenticar) {
  if (-not $Fonte) { throw 'Informe -Fonte ou use -SoAutenticar.' }
  $Fonte = $Fonte | ForEach-Object { (Resolve-Path $_).Path }
}

$stamp  = Get-Date -Format 'yyyyMMdd_HHmmss'
$log    = Join-Path $logDir "tds_$stamp.log"
$tmp    = Join-Path $env:TEMP "tds_cli_$stamp.ini"

$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine('[user]')
[void]$sb.AppendLine('showConsoleOutput=true')
[void]$sb.AppendLine("logToFile=$log")
[void]$sb.AppendLine((Get-Content $auth -Raw))
if (-not $SoAutenticar) {
  [void]$sb.AppendLine('[compile]')
  [void]$sb.AppendLine('action=compile')
  [void]$sb.AppendLine('program=' + ($Fonte -join ','))
  [void]$sb.AppendLine('recompile=' + $(if ($Recompilar) { 'T' } else { 'F' }))
  [void]$sb.AppendLine("includes=$includes")
}
[void]$sb.AppendLine('[logoff]')
[void]$sb.AppendLine('action=logoff')

try {
  Set-Content -Path $tmp -Value $sb.ToString() -Encoding ASCII
  $p = Start-Process -FilePath $advpls.FullName -ArgumentList @('cli', "`"$tmp`"") -NoNewWindow -PassThru
  if (-not $p.WaitForExit($TimeoutSeg * 1000)) {
    $p.Kill()
    Write-Host "TIMEOUT: advpls nao terminou em $TimeoutSeg s (processo encerrado). Veja o error.log do Protheus e o dbconsole.log."
    $rc = 99
  } else {
    $rc = $p.ExitCode
  }
  if (Test-Path $log) { Get-Content $log | Where-Object { $_ -notmatch 'psw|password|senha' } }
} finally {
  Remove-Item $tmp -Force -ErrorAction SilentlyContinue
}

Write-Host "`nLog: $log"
Write-Host "Codigo de saida: $rc"
exit $rc
