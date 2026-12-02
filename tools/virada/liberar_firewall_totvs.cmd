@echo off
REM Libera no Firewall (somente rede PRIVADA) as portas do Protheus local: 1257, 8080, 8099, 21021.
REM Executar com botao direito > "Executar como administrador".
powershell -NoProfile -Command "New-NetFirewallRule -DisplayName 'TOTVS portas locais' -Direction Inbound -Protocol TCP -LocalPort 1257,8080,8099,21021 -Action Allow -Profile Private | Out-Null; Get-NetFirewallRule -DisplayName 'TOTVS*' | Format-Table DisplayName,Enabled,Profile -AutoSize"
pause
