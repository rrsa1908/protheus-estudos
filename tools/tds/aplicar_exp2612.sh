#!/bin/bash
# Aplica os patches da expedicao dez/2026 (extraido/exp2612), base primeiro.
# Uso: aplicar_exp2612.sh [SEG ...]   (sem argumento: todos)   ANTIGOS=True forca programas antigos.
# Para no primeiro patch que nao confirmar MS_DBGAPPLYPATCH OK + abort FALSE.
A=$(ls -d ~/.vscode/extensions/totvs.tds-vscode-*/node_modules/@totvs/tds-ls/bin/windows/advpls.exe | sort | tail -1)
X=/c/TOTVS/pacotes/12.1.2510/extraido/exp2612
L=/c/TOTVS/tools/tds/logs; mkdir -p $L
AUTH=/c/TOTVS/tools/tds/auth.ini
ORDEM="$*"
[ -z "$ORDEM" ] && ORDEM="LIB SMARTLINK CENTRAL PROTHEUS_APPS BACKOFFICE $(ls $X | grep -v -E '^(BIN_.*|LIB|SMARTLINK|CENTRAL|PROTHEUS_APPS|BACKOFFICE)$')"
for s in $ORDEM; do
  if [ $s = CENTRAL ]; then p=$(ls $X/CENTRAL/*_op.ptm); else p=$(find $X/$s -maxdepth 2 -iname '*.ptm' | head -1); fi
  [ -f "$p" ] || { echo "$s SEM PTM"; exit 1; }
  ini=$L/exp2612_$s.ini; log=$L/exp2612_$s.log
  { cat $AUTH; printf '\n[patchApply]\naction=patchApply\npatchFile=%s\nlocalPatch=True\nvalidatePatch=False\napplyOldProgram=%s\n[logoff]\naction=logoff\n' "$(cygpath -w "$p")" "${ANTIGOS:-False}"; } > $ini
  rm -f $log
  timeout 1800 "$A" --log-file "$(cygpath -w $log)" cli "$(cygpath -w $ini)" >/dev/null 2>&1
  rm -f $ini
  if grep -aq 'MS_DBGAPPLYPATCH OK' $log && grep -aq 'abort set to FALSE' $log; then r=OK; else r=FALHA; fi
  echo "$(date +%H:%M:%S) $s $r"
  echo "$(date '+%F %T') [exp2612] patch $s $r (antigos=${ANTIGOS:-False})" >> /c/TOTVS/tools/virada/virada.log
  [ $r = OK ] || { grep -a -i -E 'error|fail|older|falha|abort' $log | grep -vi psw | tail -8 | cut -c1-220; exit 1; }
done
echo "PATCHES CONCLUIDOS"
