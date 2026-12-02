# Plano econômico de tokens – atualização 2510 (expedição contínua nov/2026)

## Regras gerais
- Claude roda tudo por **script em segundo plano** e lê só o **resumo** (uma linha por item). Nada de ler log inteiro.
- **Sem navegador/screenshot** do lado do Claude, salvo quando não houver alternativa. Telas do Protheus ficam com o Robson.
- Robson responde com o **resultado curto** ("Término Normal", ou o texto do erro).
- Mensagens só **ao final de cada etapa** ou em caso de erro.

## Etapas
| # | Etapa | Quem | Como |
|---|---|---|---|
| 1 | Backup RPO/systemload/ini/banco | Claude | feito (C:\TOTVS\backup\pre_expedicao_20261128_2037 + TOTVS_pre_expedicao_20261128_2037.bak) |
| 2 | AppServer exclusivo | Claude | feito (JOBS= e HTTPV11 Enable=0) |
| 3 | 23 patches (SmartLink + 22) | Claude | `tools\tds\aplicar_lote.sh`, resumo por pacote |
| 4 | UPDDISTR dos 18 dicionários | Claude (automático) ou Robson (tela) | 1º tentativa: `upddistr_param.json` (sem tela). Se falhar: Claude troca o systemload por script e o Robson roda o UPDDISTR na tela, respondendo só o resultado |
| 5 | Voltar ini normal e reiniciar | Claude | script |
| 6 | Validar | Robson | abrir Central de Diagnóstico e dizer o que ficou "Desatualizado" |

## Pacotes sem dicionário (só patch)
AGRO, MNT, RH_MI, SMARTLINK, TSS_PROTHEUS. (TSS puro não se aplica: é do servidor TSS.)

## Arquivos extras (config/rdmakes/dots) 
COMEX, JURI, MDT, MNT, RH, SGA: extrair no RootPath conforme o manifest, por script, no fim.
