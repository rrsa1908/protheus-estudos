#!/bin/bash
# Copia os ZIPs da expedicao dez/2026 de Downloads para pacotes\...\expedicao_2026-12, testa e extrai por segmento.
# Pode ser repetido: pula o que ja foi extraido.
D=/c/Users/rrsa/Downloads
P=/c/TOTVS/pacotes/12.1.2510/expedicao_2026-12; X=/c/TOTVS/pacotes/12.1.2510/extraido/exp2612
mkdir -p $P $X
um() { z=$1; seg=$2
  [ -f $X/$seg/.ok ] && return
  cp -n "$D/$z" "$P/$z"
  if unzip -tqq "$P/$z" >/dev/null 2>&1; then mkdir -p $X/$seg && unzip -qo "$P/$z" -d $X/$seg && touch $X/$seg/.ok && echo "ok $seg"; else echo "ZIP COM ERRO $z"; fi; }
cd $D
for z in 26-1[12]-*_ATUALIZACAO_12.1.2510_*_EXPEDICAO_CONTINUA.ZIP; do
  [ "$z" = 26-12-07_ATUALIZACAO_12.1.2510_GTP_EXPEDICAO_CONTINUA.ZIP ] && continue   # substituido pelo de 21/12
  s=${z#*12.1.2510_}; um "$z" "${s%_EXPEDICAO_CONTINUA.ZIP}" &
  while [ $(jobs -r | wc -l) -ge 4 ]; do sleep 0.3; done
done
um 26-11-23-SMARTLINK-2.7.7_ONCA.ZIP SMARTLINK
um 26-12-09-LIB_LABEL_20261123_P12_ONCA.ZIP LIB
um 26-12-07-CENTRAL_DE_ATUALIZACOES_V2_9_5.ZIP CENTRAL
um 26-12-07-P12_APPSERVER_BUILD-24.3.1.11_WINDOWS_X64.ZIP BIN_APPSERVER
um 26-12-07-P12_SMARTCLIENT_WEBAPP_10.2.5-WINDOWS_X64.ZIP BIN_WEBAPP
wait
