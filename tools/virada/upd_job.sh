#!/bin/bash
# Roda o UPDDISTR via job para UM pacote: upd_job.sh <SEG> <sim|real>
# Troca sdfbra/hlpdf do systemload, grava upddistr_param.json, sobe AppServer com [UPDJOB], espera result.json.
SEG=$1; MODO=$2
X=/c/TOTVS/pacotes/12.1.2510/extraido/exp2611/$SEG/sdf/bra
SL=/c/TOTVS/Erp/Protheus_Data/systemload
AS=/c/TOTVS/Erp/Protheus/appserver
PSW=$(grep -a '^psw=' /c/TOTVS/tools/tds/auth.ini | cut -d= -f2-)
[ -f $X/sdfbra.txt ] || { echo "$SEG sem sdf"; exit 1; }
cp -f $X/sdfbra.txt $X/hlpdf*.txt $SL/
rm -f $SL/result.json $SL/upddistr_param.json
SIM=false; [ "$MODO" = sim ] && SIM=true
cat > $SL/upddistr_param.json <<EOF
{"password":"$PSW","simulacao":$SIM,"localizacao":"BRA","sixexclusive":true,"empresas":["99"],"logprocess":true,"logatualizacao":false,"logwarning":false,"loginclusao":false,"logcritical":true,"updstop":false,"okfiletimeout":1800,"deletebkp":false,"keeplog":false,"oktoall":true}
EOF
# ini do job: exclusivo + UPDJOB
sed -e 's/^JOBS=$/JOBS=UPDJOB/' $AS/appserver.ini.excl_exp2611 > $AS/appserver.ini
printf '\n[UPDJOB]\nMAIN=UPDDISTR\nENVIRONMENT=ENVIRONMENT\n' >> $AS/appserver.ini
for p in $(tasklist | grep -i '^appserver.exe' | awk '$3=="Console"{print $2}'); do taskkill //PID $p //F >/dev/null; done
sleep 3
( cd $AS && ./appserver.exe -console >/dev/null 2>&1 & )
t0=$(date +%s)
while [ ! -f $SL/result.json ] && [ $(( $(date +%s) - t0 )) -lt 2400 ]; do sleep 10; done
sleep 5
for p in $(tasklist | grep -i '^appserver.exe' | awk '$3=="Console"{print $2}'); do taskkill //PID $p //F >/dev/null; done
cp -f $AS/appserver.ini.excl_exp2611 $AS/appserver.ini
rm -f $SL/upddistr_param.json
if [ -f $SL/result.json ]; then r=$(tr -d '\r\n' < $SL/result.json | cut -c1-300); cp $SL/result.json /c/TOTVS/tools/virada/result_${SEG}_$MODO.json; else r="SEM result.json (timeout $(( $(date +%s) - t0 ))s)"; fi
echo "$(date +%H:%M:%S) $SEG $MODO: $r"
echo "$(date '+%F %T') [exp2611] UPDDISTR $SEG $MODO: $r" >> /c/TOTVS/tools/virada/virada.log
