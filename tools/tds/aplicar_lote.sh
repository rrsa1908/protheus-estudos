#!/bin/bash
# Aplica em lote os patches de C:\TOTVS\pacotes\12.1.2510\extraido\exp2611 (SMARTLINK primeiro).
# Saida resumida: uma linha por pacote. Logs completos em tools/tds/logs/lote_*.
A=$(ls -d ~/.vscode/extensions/totvs.tds-vscode-*/node_modules/@totvs/tds-ls/bin/windows/advpls.exe | sort | tail -1)
X=/c/TOTVS/pacotes/12.1.2510/extraido/exp2611
L=/c/TOTVS/tools/tds/logs; mkdir -p $L
AUTH=/c/TOTVS/tools/tds/auth.ini
ORDEM="SMARTLINK $(ls $X | grep -v -E '^(SMARTLINK|TSS)$')"
for s in $ORDEM; do
  p=$(find $X/$s -maxdepth 2 -iname '*.ptm' | head -1)
  ini=$L/lote_$s.ini; log=$L/lote_$s.log
  { cat $AUTH; printf '\n[patchApply]\naction=patchApply\npatchFile=%s\nlocalPatch=True\nvalidatePatch=False\napplyOldProgram=False\n[logoff]\naction=logoff\n' "$(cygpath -w "$p")"; } > $ini
  rm -f $log
  timeout 1800 "$A" --log-file "$(cygpath -w $log)" cli "$(cygpath -w $ini)" >/dev/null 2>&1
  rm -f $ini
  err=$(grep -a -i -E 'COMPILEERROR|error\||failed|falha' $log | grep -v -i 'psw' | head -1 | cut -c1-160)
  fim=$(grep -a -c -i 'End Build\|Patch applied\|aplicado' $log)
  echo "$(date +%H:%M:%S) $s fim=$fim ${err:+ERRO: $err}"
done
echo "$(date '+%F %T') [exp2611] lote de patches concluido" >> /c/TOTVS/tools/virada/virada.log
