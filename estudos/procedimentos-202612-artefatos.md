# Procedimento – atualização de artefatos de dezembro/2026 – Protheus local (C:\TOTVS)

**Situação: planejado, não executado.** Aplicar só depois de 07/12/2026, quando os pacotes estiverem no portal, e com a confirmação do Robson em cada passo que mexe no AppServer ou no RPO.
Formato e scripts iguais aos de `procedimentos-20261128.md`. Log da execução: `C:\TOTVS\tools\virada\virada.log`.

## 1. Motivo
Comunicado TOTVS (releases 12.1.2410, 12.1.2510 e 12.1.2610):
- A partir de **07/12/2026**, as patches expedidas exigem atualizados quatro artefatos: **AppServer, WebApp, Pacote de Apps PO-UI e LIB**.
- Com algum desses artefatos desatualizado, o sistema mostra **alertas** no acesso.
- Atualizar a **LIB sem os demais** pode **bloquear** o uso.

Outros pontos que entram na mesma janela, vistos no levantamento de 03/12/2026:
- **Apps PO-UI incompletos:** o `http-root\app-root` só tem 8 apps (home, toolbar, smartx, diagnostic-center-ui, ctba940, preindex, protheuslib-tface, mp_integrity_validation). Não há nenhum app fiscal. Causa provável da **tela cinza** em Facilitadores → Configurador de Tributos.
- **Backoffice de dez/2026** (RAD: `MV_TIPIMP`, títulos `CB-`/`BE-`/`BM-`) não aplicado. O último é o de 31/10.
- **RPO de 1,9 GB** (`apo\2510\tttm120.rpo`): desfragmentação pendente desde 28/11.
- Menus 2510 (`25-10-06-BRA-MENUS_12_1_2510.ZIP`): pendente desde 28/11.

Itens acrescentados em 05/12/2026, a partir da leitura do comunicado TOTVS Informa (02/12) e das notícias de Protheus trocadas na consultoria:
- **Desligamento automático de PIS/COFINS** (TDN pageId 1103673321): a TDN anuncia a publicação para **30/11/2026** na expedição contínua do **Fiscal** (confirmar no portal se saiu). É depois da virada de 28/11, então não está no ambiente local.
- **NFS-e padrão nacional, NT 009/2026 v1.04** (pacote de 03/11/2026, troca de `vDedRed`/`gReeRepRes` pelo bloco `vAjusteBC` com código de 3 dígitos): fica depois da última Backoffice aplicada (31/10). Entra junto com a Backoffice de dez/2026.
- **Release 12.1.2610** lançado na Semana Protheus 2026 (27/10). Não entra nesta janela: avaliar migração 2510 → 2610 à parte, com o plano `virada-versao-plano.md`.
- **IBS/CBS na base do ICMS a partir de 2027** (atos de AL, DF, ES, MG, PR, PE, RS e SP; em SP, RC 32.303/2025, 32.931/2025, 33.083/2026 e 40.123/2026): é configuração e estudo, não pacote. Avaliar depois da janela, no laboratório CBS/IBS.

## 2. Situação antes (03/12/2026)
| Componente | Versão atual | Ação |
|---|---|---|
| AppServer | 24.3.1.9, build 7.00.240223P-20260715 (`appserver.exe` de 15/07/2026) | Atualizar |
| WebApp | 10.2.1 (`webapp.dll` de 02/07/2026) | Atualizar |
| Apps PO-UI | 8 apps, sem os fiscais | Aplicar o pacote completo |
| LIB | ONCA 16/10/2026 + SmartLink 2.7.6 | Atualizar **por último** entre os artefatos |
| Backoffice | Expedição de 31/10/2026 | Aplicar a de dez/2026 |
| DBAccess | 26.1.0.1 | Não citado; conferir as notas da expedição |
| License Server Virtual | 3.7.2 | Não citado; conferir as notas |
| WebAgent | 1.1.2 | Não citado |
| TSS | Não instalado | Fora desta janela (item futuro do laboratório CBS/IBS) |

## 3. Pacotes a baixar (Robson, no Portal do Cliente)
Baixar em `C:\TOTVS\pacotes\12.1.2510\expedicao_2026-12\`. Busca no portal por palavra-chave, como em 28/11.
1. AppServer: binário novo para Windows x64, release 12.1.2510.
2. WebApp: `webapp.dll` novo.
3. Pacote de Apps PO-UI: o completo, que inclui os apps de Livros Fiscais/Configurador.
4. LIB: a mais recente da 2510 (conferir se já traz o SmartLink ou se ele vem à parte).
5. Expedição contínua Backoffice de dez/2026 (cobre a NFS-e NT 009/2026 v1.04 e o RAD) e a **expedição contínua Fiscal com o desligamento de PIS/COFINS (30/11/2026)**, além dos outros segmentos que tiverem saído depois de 28/11.
6. Menus 2510, se ainda não estiver baixado.

Antes de aplicar, ler as notas de cada pacote: versões mínimas de DBAccess e License Server, e a ordem exigida.

## 4. Passo a passo
| # | Passo | Como | Confirmação |
|---|---|---|---|
| 0 | Fechar sessões | Encerrar SmartClient/WebApp e o TDS; nenhum usuário conectado | — |
| 1 | **Backup** | `C:\TOTVS\backup\pre_artefatos_202612_<hora>\`: pasta `appserver` inteira, `webapp.dll`, `http-root\app-root`, RPO (`apo\2510`), `mycustom.rpo`, `systemload`, todos os `.ini`. Banco: `TOTVS_pre_artefatos_202612.bak` com VERIFYONLY | Robson |
| 2 | Parar o AppServer | Encerrar o `appserver.exe -console` | Robson |
| 3 | **AppServer** | Substituir os binários na pasta `appserver` (guardar a anterior como `appserver_240319`). Manter o `appserver.ini` | Robson |
| 4 | **WebApp** | Trocar o `webapp.dll` (guardar como `webapp.dll.10.2.1`) | — |
| 5 | Subir em **modo exclusivo** | `appserver.ini.excl_exp2611` (sem jobs/REST). Conferir o build no console e `http://localhost:8099` | Robson |
| 6 | **Apps PO-UI** | Conforme a nota do pacote (patch no RPO ou cópia para `http-root\app-root`). Conferir que surgiram os apps fiscais | Robson |
| 7 | **LIB** | `aplicar_lote.sh` só com a LIB (e o SmartLink, se vier à parte). Sucesso = `MS_DBGAPPLYPATCH OK` + `End Build` | Robson |
| 8 | **Backoffice dez/2026** e demais segmentos | `aplicar_lote.sh`; depois `upd_lote.sh` (simulação e real), um UPDDISTR por pacote | Robson |
| 9 | Menus 2510 | Aplicar o pacote de menus | Robson |
| 10 | **Desfragmentar o RPO** | Pelo TDS/advpls (defrag do RPO), ainda em modo exclusivo; comparar o tamanho antes e depois | Robson |
| 11 | Modo normal | Restaurar `appserver.ini.normal_exp2611`, reiniciar, **reconectar o TDS** (lição BlackTDN) | — |

Regras:
- **Nunca aplicar a LIB antes dos passos 3, 4 e 6.**
- **Nunca rodar dois lotes juntos** (trava `upd_lote.lock`).

## 5. Conferência depois
- [ ] Console: build novo do AppServer; WebApp na versão nova.
- [ ] `http://localhost:8099` e REST `http://localhost:8080/rest` respondendo 200.
- [ ] Login sem alerta de artefato desatualizado.
- [ ] Central de Diagnóstico (Shift+F6, ⋮ Atualizar): Expedição Contínua, Binários e LIB **Atualizado**.
- [ ] Livros Fiscais → Facilitadores → **Configurador de Tributos abre** (sem tela cinza).
- [ ] `FISA170` abre pelo menu ou pela busca (programa inicial sempre `SIGAMDI`; `FISA170` como programa inicial dá erro "must be declared as main or user").
- [ ] `MV_TIPIMP` aceita os tipos do RAD; tabela `CKB990` criada ao abrir a importação da cClassTrib.
- [ ] `error.log` sem erros novos; RPO com tamanho menor.
- [ ] Compilação de teste pelo TDS entra no RPO.
- [ ] Desligamento de PIS/COFINS disponível (rotina do facilitador e campos citados na TDN pageId 1103673321).
- [ ] NFS-e: o XML da DPS sai com `vAjusteBC` (NT 009/2026 v1.04) quando houver ajuste de base.

## 6. Volta atrás (rollback)
1. Parar o AppServer.
2. Restaurar do backup do passo 1: pasta `appserver`, `webapp.dll`, `app-root`, RPO, `mycustom.rpo` e `.ini`.
3. Se o UPDDISTR real já tiver rodado, restaurar também o banco (`.bak`), porque o dicionário mudou.
4. Subir no modo normal e repetir a conferência.

## 7. Vigilância contínua (manter o ambiente em dia)
Toda semana (dia útil), ler e cruzar com este procedimento:
- TOTVS Informa, Backoffice/Protheus: comunicados de artefatos e prazos.
- Central de Atendimento TOTVS: acompanhamento das notas técnicas da reforma (Protheus Fiscal e TSS).
- Notícias de Protheus trocadas na consultoria (Teams), resumidas sem dados de clientes.
- Central de Diagnóstico (Shift+F6): o que aparece como **Desatualizado**.

Cada novidade vira uma linha aqui (o que é, data de publicação, se já está no ambiente local, ação).

## 8. Depois da janela
- Retomar o **laboratório CBS/IBS** (memória `laboratorio-cbs-ibs-pendente`), já no ambiente atualizado.
- Atualizar `CLAUDE.md` (seção de versões) e as memórias com as versões novas.
- Na oferta de consultoria: incluir o pré-requisito de artefatos de 07/12/2026 no diagnóstico (questionário B01) e no passo de atualização técnica.
