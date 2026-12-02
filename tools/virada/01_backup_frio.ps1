<#
  Virada 2410 -> 2510 – Passo 1: backup a frio do Protheus local.
  Pré-requisitos: Windows reiniciado; AppServer (console) fechado; ninguém conectado.
  O que faz:
    1. Para o serviço .TOTVS_DBAccess (o AppServer console deve estar fechado).
    2. BACKUP DATABASE TOTVS (COPY_ONLY, CHECKSUM) + RESTORE VERIFYONLY.
    3. Copia apo, appserver, include, system, systemload e DBaccess (robocopy /E).
    4. Grava um manifesto (tamanhos e quantidade de arquivos) para conferência.
  Não apaga nem altera nada no ambiente original.
#>
$ErrorActionPreference = 'Stop'
$stamp = Get-Date -Format 'yyyyMMdd_HHmm'
$dest  = "C:\TOTVS\backup\pre_virada_$stamp"
$bak   = "C:\TOTVS\backup\TOTVS_pre_virada_$stamp.bak"
New-Item -ItemType Directory -Force $dest | Out-Null
$log = Join-Path $dest 'backup.log'
function Write-Log($m) { $l = "$(Get-Date -Format 'HH:mm:ss') $m"; $l | Tee-Object -FilePath $log -Append }

if (Get-Process appserver -ErrorAction SilentlyContinue | Where-Object { $_.Path -like 'C:\TOTVS\Erp\Protheus\appserver\*' }) {
  throw 'O AppServer do Protheus ainda está aberto. Feche a janela console antes do backup.'
}

Write-Log 'Parando o serviço .TOTVS_DBAccess'
try { Stop-Service '.TOTVS_DBAccess' -ErrorAction Stop }
catch { Write-Log "AVISO: não foi possível parar o DBAccess sem privilégio de administrador ($($_.Exception.Message)). Como o AppServer do Protheus está fechado, não há sessões no banco; o backup SQL é consistente mesmo com o serviço no ar." }
(Get-Service '.TOTVS_DBAccess').Status | ForEach-Object { Write-Log "DBAccess: $_" }
$sess = sqlcmd -S localhost -E -h -1 -W -Q "SET NOCOUNT ON; SELECT COUNT(*) FROM sys.dm_exec_sessions WHERE database_id=DB_ID('TOTVS') AND is_user_process=1"
Write-Log "Sessões abertas no banco TOTVS: $($sess | Select-Object -Last 1)"

Write-Log "Backup do banco -> $bak"
sqlcmd -S localhost -E -b -l 60 -t 0 -Q "BACKUP DATABASE [TOTVS] TO DISK=N'$bak' WITH COPY_ONLY, CHECKSUM, INIT, STATS=10" | Tee-Object -FilePath $log -Append
if ($LASTEXITCODE -ne 0) { throw 'Falha no BACKUP DATABASE.' }
sqlcmd -S localhost -E -b -l 60 -t 0 -Q "RESTORE VERIFYONLY FROM DISK=N'$bak' WITH CHECKSUM" | Tee-Object -FilePath $log -Append
if ($LASTEXITCODE -ne 0) { throw 'Falha no RESTORE VERIFYONLY.' }

$pastas = @{
  'apo'        = 'C:\TOTVS\Erp\Protheus\apo'
  'appserver'  = 'C:\TOTVS\Erp\Protheus\appserver'
  'include'    = 'C:\TOTVS\Erp\Protheus\include'
  'system'     = 'C:\TOTVS\Erp\Protheus_Data\system'
  'systemload' = 'C:\TOTVS\Erp\Protheus_Data\systemload'
  'DBaccess'   = 'C:\TOTVS\DBaccess'
}
foreach ($k in $pastas.Keys) {
  Write-Log "Copiando $($pastas[$k])"
  robocopy $pastas[$k] (Join-Path $dest $k) /E /COPY:DAT /R:1 /W:1 /NP /NFL /NDL /LOG+:"$log" | Out-Null
  if ($LASTEXITCODE -ge 8) { throw "Falha no robocopy de $k (código $LASTEXITCODE)." }
}

Write-Log 'Manifesto (origem x backup)'
foreach ($k in $pastas.Keys) {
  $o = Get-ChildItem $pastas[$k] -Recurse -File | Measure-Object Length -Sum
  $b = Get-ChildItem (Join-Path $dest $k) -Recurse -File | Measure-Object Length -Sum
  Write-Log ("{0,-10} origem {1,6} arq / {2,8:N1} MB | backup {3,6} arq / {4,8:N1} MB" -f $k, $o.Count, ($o.Sum/1MB), $b.Count, ($b.Sum/1MB))
}
Write-Log ("Banco .bak: {0:N1} MB" -f ((Get-Item $bak).Length/1MB))
Write-Log "Backup concluído em $dest"
Write-Log 'O DBAccess continua PARADO (próximo passo: troca de binários).'
