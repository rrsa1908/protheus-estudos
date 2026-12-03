# TAF – como funciona (TOTVS Automação Fiscal, SIGATAF)

Estudo de 01/12/2026. Fontes:
- dicionário (`SX2990`/`SX3990`/`SX6990`) e menu (`sigataf.xnu`) do Protheus local 12.1.2510;
- documentação oficial na TDN: [TSI – TAF Service Integration](https://tdn.totvs.com/display/public/TAF/TSI+-+TAF+Service+Integration) (atualizada em 19/10/2026) e [Monitor de Eventos – TAF](https://tdn.totvs.com/display/public/TAF/Monitor+de+Eventos+-+TAF+-+P12).

## 1. A ideia central

O TAF é um **repositório fiscal separado do ERP**. Ele não emite nota nem lança título: **recebe uma cópia** (tabelas "espelho") dos cadastros, documentos e apurações do ERP, organiza no formato de cada obrigação, apura, valida e **transmite ao governo pelo TSS**. Também guarda o **recibo e o histórico de versões** de cada evento.

```
 ERP Protheus (SA1, SA2, SB1, SF1/SF2, SFT, SF3, SE1, SE2, CT1, CTT...)
        │  integração (TSI, Smart Schedule, Extrator ou nativa)
        ▼
 TAF – tabelas espelho        C1H participantes · C1L itens · C1G processos
        │                     C20/C30 documentos fiscais · C35 tributos (inclui CBS/IBS)
        │  apuração / geração de eventos
        ▼
 TAF – eventos               Reinf (T95 R-2010, CMN R-2020, V5C R-4020...)
        │                     eSocial (C9V trabalhador, CUP vínculo, CM6 afastamento...)
        │                     ECF, apurações ICMS/IPI/CPRB, eventos da reforma (T7A...)
        │  transmissão
        ▼
 TSS ───────────────► Governo (Reinf, eSocial, SEFAZ) ──► recibo / totalizador
                                                            V1T (R-2010), V0Y, V0Z...
```

Por isso o TAF funciona também para **ERPs que não são Protheus** (Datasul, RM e outros), pelo Extrator. Quando o TAF roda como módulo do Protheus, no mesmo banco, usa-se o TSI ou o Smart Schedule.

## 2. Como os dados entram (integração ERP → TAF)

| Método | Como funciona | Quando usar |
|---|---|---|
| **TSI – TAF Service Integration** | Job que lê as tabelas do ERP com base no campo **`S_T_A_M_P_`** (data e hora da última alteração do registro) e grava no TAF comparando com o campo **`STAMP`** das tabelas do TAF. Integra só o que mudou desde a última execução. Erros ficam na **`V5R`**, com painel em *Eventos Reinf → Painel Reinf → Monitor TSI*. | TAF como módulo do Protheus (mesmo banco). Bancos homologados: MSSQL, Oracle, Postgres |
| **Integração Smart Schedule** | Novo modelo, sobre o Smart Schedule do Configurador. Log na `T01`. | Também com o TAF como módulo. **A migração do TSI para o Smart Schedule é definitiva**: voltar ao TSI corrompe a integração |
| **Extrator Fiscal** | Programa que extrai os dados do ERP em layouts (T013, T015…) para o TAF | ERP sem integração on-line, ou outro ERP TOTVS |
| **Integração nativa** (`MV_INTTAF`) | As rotinas do ERP gravam direto no TAF | Hoje **desligada** no ambiente local (`MV_INTTAF = N`) |

**Tabelas do ERP lidas pelo TSI** (recebem o campo `S_T_A_M_P_`): SB1, SFT, SF4, SB5, SA1, SA2, SA4, SAH, CT1, F2Q, CDN, SE1, SE2, CCF, SF1, SF2, SF3, CCE, SYD, CDH, SON, CKX, CDT, CDG, CTT e CD1.
**Tabelas do TAF com controle `STAMP`:** C1G, C1H, C1J, C1L, C1N, C1O, C20, LEM, V5R, C3Q, C0A, C2S, C3J, T9C, C5M (e `NYS_TSTAMP`).

### Regras do TSI que pegam projetos
1. **Participante só integra se tiver movimento com financeiro.** Cliente ou fornecedor sem `S_T_A_M_P_` só entra no TAF quando `A1_ULTCOM`/`A2_ULTCOM` está preenchido. Esse campo só é preenchido quando a nota é lançada pelo `MATA103`/`MATA461` **com TES que gera duplicata (`F4_DUPLIC = S`)**.
   → Liga direto com o achado do O2C: **nota de serviço com TES sem financeiro** não cobra o cliente **e** pode deixar o participante fora do TAF.
2. **Nota sem espécie não integra** (`FT_ESPECIE`/`F3_ESPECIE` em branco), para evitar duplicidade.
3. **NFS-e:** o TAF grava o número da nota eletrônica (`FT_NFELETR`) em `C20_NUMDOC`. Enquanto a NFS-e não for transmitida, grava o número do RPS. Depois da autorização, o TSI **apaga o registro do RPS e grava de novo com o número eletrônico**. Portanto, a NFS-e precisa ser autorizada antes do fechamento do Reinf.
4. **Tamanho de campo:** se o ERP aumentar um campo (ex.: casas decimais do preço) e o espelho do TAF não acompanhar, a integração falha (erro na `V5R`).
5. **Filiais em paralelo** com cadastros totalmente compartilhados podem duplicar participantes: configurar o schedule em modo sequencial.
6. **Documentos divergentes:** tela que compara ERP × TAF e permite **reintegrar**, o que atualiza o `S_T_A_M_P_` para o documento ser lido de novo.
7. **CBS/IBS (reforma tributária):** desde a expedição contínua de 12/2025, o TSI integra os tributos calculados pelo Configurador de Tributos para a tabela **`C35`**.

## 3. Status dos dados no TAF

**Documento fiscal (`C20_STATUS`):** 0 = chave gravada · 1 = em processamento · 2 = processado/integração completa · 3 = inclusão manual · 4 = integrado e alterado manualmente.

**Cadastros e eventos (`C1H_STATUS`, `T95_STATUS`, `CMN_STATUS`...):**

| Status | Significado |
|---|---|
| 0 | Registro válido (pronto para transmitir) |
| 1 | Registro inválido (erro de validação) |
| 2 | Transmitido (aguardando retorno) |
| 3 | Transmitido com inconsistência (rejeitado) |
| 4 | **Transmitido com sucesso** (tem recibo) |
| 6 / 7 | Exclusão transmitida / exclusão com sucesso |

## 4. Ciclo de vida de um evento (exemplo: Reinf R-2010)

Cada tabela de evento tem os mesmos campos de controle:

| Campo (ex.: `T95_`) | Função |
|---|---|
| `_PERAPU` | Período de apuração (AAAAMM) |
| `_EVENTO` | **I** = inclusão · **A** = alteração (retificação) · **E** = exclusão |
| `_VERSAO` | Versão do registro |
| `_ATIVO` | 1 = versão vigente · 2 = versão histórica |
| `_STATUS` | Ver Seção 3 |
| `_PROTUL` | **Recibo** da última transmissão aceita |
| `_PROTPN` | Recibo **anterior**, exigido pelo governo na retificação |
| `_XMLID` | Identificação do XML enviado |

**Fluxo:**
1. O documento integra (C20/C30).
2. A apuração gera o evento (`_EVENTO = I`, status 0).
3. Transmissão pelo TSS (status 2).
4. Retorno: aceito, com recibo em `_PROTUL` e status 4, ou rejeitado, com status 3 e o erro no log (`T0X`, erros TAF×TSS).
5. Se o documento mudar depois de aceito, gera-se **nova versão** com `_EVENTO = A`. O recibo anterior vai para `_PROTPN`, a versão antiga fica com `_ATIVO = 2` e a nova é transmitida.
6. Para anular: exclusão (R-9000 no Reinf, `TAFA490`).
7. O governo devolve **totalizadores** (R-9001/R-9011), gravados em `V1T` (R-2010), `V0Y` (R-2040), `V0Z` (R-2060) etc. Eles são a base da **DCTFWeb**.

## 5. Períodos do Reinf

| Ação | Evento | Rotina | Efeito |
|---|---|---|---|
| Abrir/controlar período | — | Períodos Reinf `TAFA503` (tabela `V1O`) | Define o período de trabalho |
| **Fechar** eventos periódicos | **R-2099** | `TAFA496` | Consolida; o governo devolve o totalizador e libera a DCTFWeb |
| **Reabrir** | **R-2098** | `TAFA502` (`V1A`/`T1S`) | Necessário para retificar depois do fechamento |
| Fechar série R-4000 | **R-4099** | (`V3W`) | Fechamento dos eventos de retenção na fonte |

**Regra de ouro:** só fechar (R-2099/R-4099) depois de conferir que **todas as notas do mês estão integradas, com NFS-e autorizada** e com os eventos em status 4.

## 6. EFD-Reinf para empresa de serviços

| Evento | Situação | Tabela | Origem no ERP |
|---|---|---|---|
| **R-1000** | Informações do contribuinte | — | Configuração inicial |
| **R-1070** | Processos administrativos e judiciais | `C1G` | Processos referenciados |
| **R-2010** | **Serviços tomados** com retenção de INSS (cessão de mão de obra/empreitada) | `T95` | Notas de entrada (SF1/SFT) com INSS retido |
| **R-2020** | **Serviços prestados** com retenção de INSS | `CMN` | Notas de saída (SF2/SFT) com INSS retido pelo cliente |
| **R-4010** | Pagamentos a pessoa física com retenção | `V5E` | Títulos pagos (SE2/SE5) |
| **R-4020** | Pagamentos a pessoa jurídica com retenção de IR, PIS, COFINS e CSLL | `V5C`/`V5D` | Títulos pagos a fornecedores PJ |
| **R-4080** | Retenção no recebimento | `V97` | Recebimentos com retenção |
| **R-2099 / R-4099** | Fechamentos | `V1O`, `V3W` | — |

### Ligação com os ciclos já estudados
- **O2C** (`o2c-servicos-blueprint.md`): as retenções de INSS que o **cliente** faz sobre a nota de serviço vão para o **R-2020**. Por isso o flag do cliente (`A1_RECINSS`), o do serviço (`B1_INSS`) e a TES precisam estar certos já no faturamento.
- **P2P / Compras:** o INSS retido nos serviços **tomados** vai para o **R-2010**. As retenções de IR, PIS, COFINS e CSLL nos **pagamentos** a fornecedores vão para a série **R-4000**, pelo momento da baixa (`MV_BX10925`).

## 7. Reforma tributária: Monitor de Eventos (`TAFA635`)
**Passo a passo completo:** `manuais/taf-monitor-eventos-reforma.md` (inclusão individual e em lote, status, correção, cancelamento, guia dos eventos, rejeições, anexo de TI).

- **Eventos da NT NF-e 2025.002 (v1.53, out/2026):** 13 eventos enviados pela empresa, mais o **110001** (cancelamento).
  - Fornecedor (emitente): 112110, 112120, 112130, 112140, 112150.
  - Adquirente (destinatário): 211110, 211124, 211128, 211130, 211140, 211150.
  - Sucessora: 212110, 212120.
  - O **211120 foi eliminado** (NT v1.40). O 412120 e o 412130 são do Fisco.
  - Todos são só para **NF-e modelo 55**, autorizados na SVRS, obrigatórios desde jan/2026 quando a situação ocorrer.
- Segundo a TDN, **enviar corretamente e no prazo é condição para a dispensa do recolhimento de IBS e CBS em 2026**.
- **Pré-requisitos:**
  - TAF atualizado depois de 01/2026 (envio em lote: 07/2026);
  - tabelas T7A–T7E (lote: T7I; log na T7D);
  - rotina `TAFA635` no menu (`CFGX013`);
  - **Smart Schedule ativo** (o schedule antigo não transmite);
  - **TSS configurado em `MV_SPEDURL`**;
  - parâmetros de eventos e ambiente (homologação/produção) em SIGAFAT > NF-e Sefaz > Outras Ações > Parâmetros > Eventos;
  - notas integradas pelo TSI ou pelo Smart Schedule, nas tabelas C20, C30 e C35, com `C20_CHVELE` e `C20_UF` preenchidos e IBS/CBS na C35 (`C35_CODTRI` 000031–000033 e 000039–000041 para CBS; 000042–000049 para IBS).
- **Transmissão:** cada evento vai para a **SPED150** do TSS (status 1 a processar, 2 em processamento, 3 falha de schema, 5 rejeição, 6 autorizado), **um por vez**, mesmo na inclusão em lote.
- **Evento autorizado não se edita:** só se cancela (110001, mesmo CNPJ e UF do original) e inclui de novo.
- **Empresa de serviços:** o Monitor não trata NFS-e. Para quem só emite NFS-e, os eventos aparecem nas **NF-e recebidas**, como adquirente: 211130 (imobilização), 211110 (crédito presumido), 211128 (aceite de nota de crédito), 211124 (perda em transporte FOB). Acompanhar na TDN se surgirem eventos para a NFS-e.
## 8. Situação no ambiente local

| Item | Situação | Para testar |
|---|---|---|
| Dicionário do TAF | 1.239 tabelas no SX2 (módulo 84) | — |
| Tabelas físicas do TAF | Nenhuma: nunca usado | Rodar o Wizard do TAF (`TAFLOAD`), que cria a estrutura |
| Integração | `MV_INTTAF = N`; TSI não configurado | Wizard do TAF com a opção TSI (cria `S_T_A_M_P_`) + job no Configurador |
| TSS | `MV_SPEDURL` vazio | Configurar o TSS (pré-requisito de toda transmissão) |
| Ambientes de transmissão | eSocial, Reinf e DeRE = **2 (testes do governo)** | Correto para laboratório: **nunca** mudar para 1 aqui |
| Smart Schedule | Não verificado | Necessário para o Monitor de Eventos |
| Monitor de Eventos (03/12/2026) | Tabelas T7A–T7E **não criadas** no banco; `T7A_CHVELE` e `C20_CHVELE` com 44 no dicionário (sem divergência); `MV_SPEDURL` **vazio** (sem TSS) | Monitor não transmite localmente |

Cada passo acima altera o ambiente (cria estrutura, campos e jobs). Só com pedido do Robson.

## 9. Armadilhas do TAF

| Sintoma | Causa | Onde olhar |
|---|---|---|
| Participante não aparece no TAF | Sem movimento com duplicata (`A1_ULTCOM` vazio); TES com `F4_DUPLIC = N` | `V5R`, cadastro do cliente, TES |
| Nota de serviço some e reaparece com outro número | Troca do RPS pelo número da NFS-e após a autorização | `C20_NUMDOC` × `FT_NFELETR` |
| Erro de integração após mudar campo no ERP | Tamanho do campo diferente no espelho do TAF | `V5R`, documentação "Erros de Integração" |
| Participante duplicado | TSI e Extrator no mesmo período, ou filiais em paralelo | `C1H` |
| Não consegue retificar | Período fechado (R-2099/R-4099) | Reabrir com R-2098 |
| Evento parado em "transmitido" | TSS sem retorno | Monitor do TSS, `T0X` |
| Eventos da reforma ficam "solicitados" | Smart Schedule inativo (só o schedule antigo ligado) | Monitor de Eventos (alerta no sino) |
| Voltar do Smart Schedule para o TSI | **Não pode**: a troca é definitiva | — |
