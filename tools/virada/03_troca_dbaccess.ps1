# Virada 2510 – troca do DBAccess 24.1.0.0 -> 26.1.0.1 (executar ELEVADO). Volta: parar serviço, renomear DBaccess_2410 -> DBaccess.
$ErrorActionPreference = 'Stop'
$log = 'C:\TOTVS\tools\virada\virada.log'
function Write-Log($m) { "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') [passo5] $m" | Out-File -Append -Encoding utf8 $log }
try {
  $svc = Get-CimInstance Win32_Service -Filter "Name='.TOTVS_DBAccess'"
  Write-Log "Servico: $($svc.PathName)"
  Stop-Service '.TOTVS_DBAccess' -Force
  (Get-Service '.TOTVS_DBAccess').WaitForStatus('Stopped', '00:01:00')
  Write-Log 'DBAccess parado'
  if (Test-Path 'C:\TOTVS\DBaccess_2410') { throw 'DBaccess_2410 ja existe' }
  Rename-Item 'C:\TOTVS\DBaccess' 'DBaccess_2410'
  New-Item -ItemType Directory 'C:\TOTVS\DBaccess' | Out-Null
  Expand-Archive 'C:\TOTVS\pacotes\12.1.2510\26-10-20-TOTVS_DBACCESS_BUILD_26.1.0.1_WINDOWS_X64.ZIP' -DestinationPath 'C:\TOTVS\DBaccess' -Force
  Copy-Item 'C:\TOTVS\DBaccess_2410\dbaccess.ini' 'C:\TOTVS\DBaccess\dbaccess.ini' -Force
  Write-Log 'Binarios 26.1.0.1 descompactados e dbaccess.ini copiado'
  Start-Service '.TOTVS_DBAccess'
  (Get-Service '.TOTVS_DBAccess').WaitForStatus('Running', '00:01:00')
  Write-Log 'DBAccess 26.1.0.1 iniciado'
  'OK' | Set-Content C:\TOTVS\tools\virada\troca_dbaccess.txt
} catch {
  Write-Log "ERRO: $($_.Exception.Message)"
  "ERRO: $($_.Exception.Message)" | Set-Content C:\TOTVS\tools\virada\troca_dbaccess.txt
}
