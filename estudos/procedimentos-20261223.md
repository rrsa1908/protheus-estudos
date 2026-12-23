# Atualização de 23/12/2026 – Protheus local (C:\TOTVS)

Sequência do lote de 28–29/11/2026 (`procedimentos-20261128.md`). Log: `tools\virada\virada.log` (marcador `[exp2612]`).

## 1. Resultado
| Componente | Antes | Depois |
|---|---|---|
| AppServer | 24.3.1.9 | **24.3.1.11** (build 25/11/2026) |
| WebApp | 10.2.1 | **10.2.5** (`webapp.dll.10.2.1` guardado). Endereço novo: `https://localhost:1257/webapp/` (a 8099 responde 200, mas é só um aviso de mudança de porta) |
| LIB ONCA | 16/10/2026 | **label 20261123, pacote de 09/12/2026** |
| SmartLink | 2.7.6 | **2.7.7** |
| Central de Atualizações | – | **2.9.5** |
| Backoffice | 31/10/2026 | **08/12/2026** |
| PROTHEUS_APPS | não aplicado | **03/12/2026** |
| RPO | 2,04 GB | 3,07 GB |

- 28 patches aplicados e 19 UPDDISTR (19/19 em simulação e 19/19 real).
- Segmentos: AGD, AGRO, BACKOFFICE, BA_WORKFLOW, COMEX, GCP, GCT, GFE, GS, GTP, JURI, LOC, MDT, MNT, OMS, PLS, PROTHEUS_APPS, QUALITY, RH, RH_MI, TAF, TMS, TSS_PROTHEUS, VAREJO, WMS + LIB, SMARTLINK, CENTRAL.
- Primeira vez neste ambiente: GCP, QUALITY, BA_WORKFLOW, PROTHEUS_APPS.
- Sem versão nova no portal em 23/12: PCP, SGA, FSM, DBAccess 26.1.0.1, License Server 3.7.2.
- Não aplicados: TSS puro (servidor TSS), PFS, DMS, SFC, Backoffice Mobile e dicionário diferencial Brasil de 16/10/2026 (anteriores ao lote de novembro, nunca aplicados).
- Tabela 05 do SX5 passou a ter CB-, CBS, IBE e IBM.

## 2. Passo a passo (reutilizável)
1. **Portal** (suporte.totvs.com → Downloads), palavra-chave `V12.1.2510`. Baixar em grupos de até 4: numa fila maior o link expira e o arquivo não chega. "DOCUMENTOS-ELETRONICOS" no portal = TSS_PROTHEUS.
2. `bash tools/virada/extrair_exp2612.sh`: copia para `pacotes\12.1.2510\expedicao_2026-12`, testa e extrai em `extraido\exp2612`.
3. **Parar o serviço `.TOTVS_PROTHEUS`** (PowerShell como administrador). Em dezembro o AppServer estava rodando pelo serviço, não em `-console`.
4. `bash tools/virada/backup_exp2612.sh` (cerca de 2 min).
5. Copiar os binários sobre `appserver\`, usar `appserver.ini.excl_exp2611` e subir com `-console`.
6. `bash tools/tds/aplicar_exp2612.sh` (24 min): LIB, SMARTLINK, CENTRAL, PROTHEUS_APPS, BACKOFFICE e os demais; `applyOldProgram=False`; para no primeiro erro.
7. `bash tools/virada/upd_exp2612.sh sim` (40 min) e depois `real` (23 min).
8. `bash tools/virada/extras_exp2612.sh`: arquivos extras conforme os manifests.
9. Restaurar `appserver.ini.normal_exp2611` e iniciar o serviço.

## 3. Observações
- O `advpls` do Backoffice terminou com *segmentation fault* depois do commit. O log mostra `MS_DBGAPPLYPATCH OK` e `abort set to FALSE`: patch gravado.
- Com `applyOldProgram=False`, o AppServer pula os fontes mais antigos que os do RPO (`skipping older source`); não é erro.
- O pacote COMEX de dezembro não traz os ZIPs citados no próprio manifest; ficaram os de novembro.
- RH `rdmakes`: 7 arquivos diferentes foram mantidos (o manifest manda não sobrescrever).

## 4. Backup e volta
- `backup\pre_exp2612_20261223_1057\` (RPO, mycustom, `.ini`, systemload, pasta appserver) e `backup\TOTVS_pre_exp2612_20261223_1057.bak` (VERIFYONLY ok).
- Volta: parar o serviço, restaurar o banco, o `tttm120.rpo` e a pasta `appserver`.

## 5. Pendências
1. ~~Conferir a Central de Diagnóstico (Shift+F6) depois do login.~~ Feito em 23/12 às 14:54, com o serviço no ar: Central de Atualizações, módulo Ativo Fixo, WebApp, LIB, SmartLink, AppServer e DBAccess = Atualizado. Em vermelho: Broker desabilitado, Windows 11 não homologado e SmartView não configurado. A aba Diagnóstico é um formulário de análise do dicionário (escolher operação e tabelas); não foi executada.
2. Desfragmentar o RPO (3,07 GB) e liberar espaço em disco.
