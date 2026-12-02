<#
  Virada 2410 -> 2510 – Passo 2: troca do AppServer, WebApp e RPO (DBAccess mantido).
  Pré-requisitos: backup do passo 1 conferido; AppServer do Protheus fechado.
  Estratégia (reversível):
    - appserver_2510 = cópia do appserver atual (ini, certificados, webagent, appmon) + binários novos por cima
    - troca de nomes: appserver -> appserver_2410 ; appserver_2510 -> appserver
    - RPO novo em apo\2510\tttm120.rpo ; SourcePath do appserver.ini aponta para ele
  Volta: renomear appserver_2410 -> appserver e voltar o SourcePath para apo.
#>
$ErrorActionPreference = 'Stop'
$pk   = 'C:\TOTVS\pacotes\12.1.2510'
$base = 'C:\TOTVS\Erp\Protheus'
$old  = Join-Path $base 'appserver'
$new  = Join-Path $base 'appserver_2510'
$keep = Join-Path $base 'appserver_2410'
$log  = 'C:\TOTVS\tools\virada\virada.log'
function Write-Log($m) { $l = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') [passo2] $m"; $l | Tee-Object -FilePath $log -Append }

if (Get-Process appserver -ErrorAction SilentlyContinue | Where-Object { $_.Path -like "$old\*" }) { throw 'AppServer do Protheus aberto: feche antes.' }
if (Test-Path $keep) { throw "$keep já existe: a troca parece já ter sido feita." }

Write-Log 'Copiando appserver atual para appserver_2510'
robocopy $old $new /E /COPY:DAT /R:1 /W:1 /NP /NFL /NDL /XF *.log console.bak | Out-Null
if ($LASTEXITCODE -ge 8) { throw "robocopy falhou ($LASTEXITCODE)" }

Write-Log 'Descompactando AppServer 24.3.1.9 por cima'
Expand-Archive -Path (Join-Path $pk '26-07-15-P12_APPSERVER_BUILD-24.3.1.9_WINDOWS_X64.ZIP') -DestinationPath $new -Force
Write-Log 'Descompactando WebApp 10.2.1 (webapp.dll)'
Expand-Archive -Path (Join-Path $pk '26-07-02-P12_SMARTCLIENT_WEBAPP_10.2.1-WINDOWS_X64.ZIP') -DestinationPath $new -Force

Write-Log 'Trocando os nomes das pastas'
Rename-Item $old $keep
Rename-Item $new $old

Write-Log 'Copiando RPO 2510 para apo\2510\tttm120.rpo'
$apo2510 = Join-Path $base 'apo\2510'
New-Item -ItemType Directory -Force $apo2510 | Out-Null
Copy-Item (Join-Path $pk '25-10-06-REPOSITORIO_DE_OBJETOS_BRASIL_12_1_2510_TTTM120.RPO') (Join-Path $apo2510 'tttm120.rpo') -Force

Write-Log 'Ajustando SourcePath do appserver.ini (backup antes)'
$ini = Join-Path $old 'appserver.ini'
Copy-Item $ini "$ini.bak_$(Get-Date -Format yyyyMMdd)_virada2510" -Force
$txt = Get-Content $ini -Raw
$txt = $txt -replace '(?im)^SourcePath=.*$', 'SourcePath=C:\TOTVS\ERP\Protheus\apo\2510'
Set-Content -Path $ini -Value $txt -Encoding ASCII -NoNewline
Select-String -Path $ini -Pattern '^(SourcePath|RPOCustom)=' | ForEach-Object { Write-Log "ini: $($_.Line)" }

$v = (Get-Item (Join-Path $old 'appserver.exe')).LastWriteTime
Write-Log "appserver.exe novo: $v"
Write-Log 'Passo 2 concluído.'
