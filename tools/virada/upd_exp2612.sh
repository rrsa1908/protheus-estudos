#!/bin/bash
# UPDDISTR da expedicao dez/2026: upd_exp2612.sh sim|real. Backoffice primeiro. Para no primeiro erro do real.
LOCK=/c/TOTVS/tools/virada/upd_lote.lock; mkdir $LOCK 2>/dev/null || { echo "JA EXISTE UM LOTE RODANDO"; exit 1; }; trap "rmdir $LOCK" EXIT
X=/c/TOTVS/pacotes/12.1.2510/extraido/exp2612; ok=1
L="BACKOFFICE $(cd $X; for s in *; do [ -f $s/sdf/bra/sdfbra.txt ] && [ $s != BACKOFFICE ] && echo $s; done)"
for s in $L; do r=$(bash /c/TOTVS/tools/virada/upd_job_exp2612.sh $s $1); echo "$r"; echo "$r" | grep -q '"success"' || { ok=0; [ "$1" = real ] && { echo "PARADO em $s"; exit 1; }; }; done
[ $ok = 1 ] && echo "UPDDISTR $1 CONCLUIDO" || echo "HOUVE FALHA na etapa $1"
