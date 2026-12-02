#!/bin/bash
# Simula todos; se todos "success", roda real em todos. Para no primeiro erro do real.
LOCK=/c/TOTVS/tools/virada/upd_lote.lock; mkdir $LOCK 2>/dev/null || { echo "JA EXISTE UM LOTE RODANDO"; exit 1; }; trap "rmdir $LOCK" EXIT
L="AGD
COMEX
FSM
GCT
GFE
GS
GTP
JURI
LOC
MDT
OMS
PCP
PLS
RH
SGA
TAF
TMS
VAREJO
WMS"
ok=1
for s in $L; do r=$(bash /c/TOTVS/tools/virada/upd_job.sh $s sim); echo "$r"; echo "$r" | grep -q '"success"' || ok=0; done
[ $ok = 1 ] || { echo "SIMULACAO COM FALHA - real nao executado"; exit 1; }
for s in $L; do r=$(bash /c/TOTVS/tools/virada/upd_job.sh $s real); echo "$r"; echo "$r" | grep -q '"success"' || { echo "PARADO em $s"; exit 1; }; done
echo "UPDDISTR LOTE CONCLUIDO"
