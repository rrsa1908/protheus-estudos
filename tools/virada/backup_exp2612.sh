#!/bin/bash
# Backup antes da expedicao dez/2026. Exige o AppServer do Protheus parado.
netstat -ano | grep -q ':1257 .*LISTENING' && { echo "AppServer ainda no ar (porta 1257)"; exit 1; }
T=$(date +%Y%m%d_%H%M); B=/c/TOTVS/backup/pre_exp2612_$T; mkdir -p $B/systemload; E=/c/TOTVS/Erp
( sqlcmd -S localhost -E -b -t 0 -Q "BACKUP DATABASE [TOTVS] TO DISK=N'C:\\TOTVS\\backup\\TOTVS_pre_exp2612_$T.bak' WITH COPY_ONLY, CHECKSUM, INIT, COMPRESSION" | tail -1
  sqlcmd -S localhost -E -b -t 0 -Q "RESTORE VERIFYONLY FROM DISK=N'C:\\TOTVS\\backup\\TOTVS_pre_exp2612_$T.bak' WITH CHECKSUM" | tail -1 ) &
cp $E/Protheus/apo/2510/tttm120.rpo $E/Protheus/apo/mycustom.rpo $B/ &
cp $E/Protheus/appserver/*.ini* $B/; cp -r $E/Protheus_Data/systemload/. $B/systemload/ &
cp -r $E/Protheus/appserver $B/appserver &
wait
cmp $E/Protheus/apo/2510/tttm120.rpo $B/tttm120.rpo && echo "RPO conferido"
diff -rq $E/Protheus/appserver $B/appserver | head -3; du -sh $B; ls -la /c/TOTVS/backup/TOTVS_pre_exp2612_$T.bak
