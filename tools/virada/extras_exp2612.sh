#!/bin/bash
# Arquivos extras da expedicao dez/2026, conforme os manifests. Copia antes o que for sobrescrever.
X=/c/TOTVS/pacotes/12.1.2510/extraido/exp2612; R=/c/TOTVS/Erp/Protheus_Data
B=$(ls -d /c/TOTVS/backup/pre_exp2612_* | tail -1)/extras_sobrescritos; T=$(mktemp -d)
ext() { # zip destino sobrescreve(s/n)
  local t=$T/$RANDOM; mkdir -p "$t" "$2"; unzip -qo "$1" -d "$t"; local n=0 i=0 k=0
  while IFS= read -r f; do f=${f#./}
    if [ ! -e "$2/$f" ]; then mkdir -p "$(dirname "$2/$f")"; cp "$t/$f" "$2/$f"; n=$((n+1))
    elif cmp -s "$t/$f" "$2/$f"; then i=$((i+1))
    elif [ $3 = s ]; then d="$B/${2#/c/TOTVS/}/$f"; mkdir -p "$(dirname "$d")"; cp -n "$2/$f" "$d"; cp "$t/$f" "$2/$f"; k=$((k+1))
    else k=$((k+1)); fi
  done < <(cd "$t" && find . -type f)
  echo "$(basename "$1") -> ${2#/c/TOTVS/}: novos=$n iguais=$i $([ $3 = s ] && echo atualizados || echo mantidos)=$k"; }
ext $X/BACKOFFICE/FIN_CONFIG.ZIP  $R/system s
ext $X/BACKOFFICE/CTB_CONFIG.ZIP  $R s
ext $X/BACKOFFICE/FIS_CONFIG.ZIP  $R s
ext $X/BACKOFFICE/FIS_RDMAKES.ZIP $R/rdmake/fiscal s
ext $X/RH/rdmakes.ZIP             $R/system/myprojects n
ext $X/MDT/template.ZIP           $R/samples s
ext $X/MDT/images.ZIP             $R/samples s
ext $X/JURI/pdftotext.ZIP         /c/TOTVS/Erp/Protheus/appserver s
rm -rf "$T"
