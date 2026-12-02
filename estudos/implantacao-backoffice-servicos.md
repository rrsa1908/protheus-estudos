# Estudo de implantação – Protheus Backoffice para empresa de serviços

Versão 1 · 01/12/2026 · ambiente de referência: Protheus local 12.1.2510 (grupo 99, filial 01).

Rotinas e parâmetros citados foram **conferidos nos menus (`*.xnu`) e no `SX6990` deste ambiente**. Os valores de parâmetro mostrados são os atuais do ambiente local, não uma recomendação: a recomendação vem na coluna ao lado.

---

## 1. Objetivo e premissas

Implantar o Backoffice do Protheus numa empresa de **serviços** (contratos, medições, NFS-e, faturamento recorrente, pouco estoque), com processos aderentes às práticas de mercado e **controles internos** em cada ciclo, sem descaracterizar o ERP.

### A "essência do ERP": regras que valem para todos os módulos
1. **Padrão primeiro.** Antes de qualquer customização: (a) processo padrão, (b) parâmetro, (c) cadastro/configuração, (d) ponto de entrada, (e) fonte próprio. Só se desce um degrau com justificativa registrada.
2. **Fonte única da verdade.** Cada dado nasce num único lugar (cliente no SA1, contrato no CN9, título no SE1) e flui pelas integrações. Planilha paralela de controle é sinal de processo mal desenhado.
3. **Integração por evento, não por digitação.** A nota gera o título, o título gera o lançamento, a medição gera o pedido. O que é integrado não se redigita.
4. **Contabilização por Lançamento Padrão (LP).** Toda movimentação relevante contabiliza por LP (`CTBA080`), nunca por lançamento manual recorrente.
5. **Período fechado é período fechado.** Datas limite por módulo e calendário contábil bloqueado após o fechamento.
6. **Rastreabilidade.** Todo lançamento contábil precisa voltar ao documento de origem.

---

## 2. Metodologia de implantação

| Fase | Entregas principais | Critério para avançar |
|---|---|---|
| **1. Iniciação** | Termo de abertura, comitê executivo, gerente de projeto, *key users* por área, cronograma macro | Patrocinador e *key users* nomeados |
| **2. Diagnóstico (As-Is)** | Mapeamento dos processos atuais, volumes, sistemas legados, obrigações fiscais, dores | Processos atuais validados pelas áreas |
| **3. Desenho (To-Be / Blueprint)** | Processos futuros no padrão Protheus, **análise fit-gap**, parametrização-alvo, plano de contas e centros de custo, matriz de acessos (SoD), matriz de controles, plano de migração | Blueprint assinado. Cada gap com decisão: processo, parâmetro, PE ou fonte |
| **4. Construção** | Parametrização, cadastros, LPs, TES, naturezas, alçadas, customizações aprovadas (fluxo `protheus-dev-local`), integrações (TSS, bancos/CNAB) | Ambiente de homologação completo |
| **5. Testes** | Teste unitário por rotina, **teste integrado ponta a ponta** (Seção 4), UAT pelos *key users*, teste de fechamento mensal | Roteiros executados sem erro bloqueante. Fechamento-teste batendo |
| **6. Treinamento** | Treinamento dos *key users* (multiplicadores), manuais por processo, treinamento dos usuários finais | Usuários aptos por perfil |
| **7. Virada (cutover)** | Carga de saldos (contábil, financeiro em aberto, ativo, contratos vigentes), congelamento do legado, checklist de virada | Saldos conciliados: legado × Protheus |
| **8. Operação assistida** | Suporte intensivo (30 a 60 dias), primeiro fechamento mensal acompanhado | Primeiro fechamento concluído no prazo |
| **9. Encerramento** | Lições aprendidas, passagem para a sustentação, backlog de melhorias | Aceite formal |

**Governança:** comitê executivo mensal, comitê do projeto semanal, *key user* dono do processo em cada área, gestão de mudanças (comunicação e resistência) e controle formal de escopo (todo gap novo passa pelo comitê).

**Ambientes:** desenvolvimento → homologação → produção, cada um com seu RPO e base. O Protheus local deste repositório faz o papel de **laboratório/desenvolvimento**.

---

## 3. Mapa de integrações

```
                     ┌──────────── CONFIGURADOR (SIGACFG) ────────────┐
                     │ empresas/filiais · usuários e grupos · acessos  │
                     │ dicionário · parâmetros · Audit Trail           │
                     └───────────────────────┬─────────────────────────┘
                                             │
  PCO (orçamento) ───── bloqueia/consome ───┼────────── bloqueia/consome ──── PCO
                                             │
 ┌─────────── P2P (pagar) ───────────┐       │       ┌────────── O2C (receber) ──────────┐
 │ COM: SC → cotação → PC → alçada   │       │       │ GCT: contrato → medição            │
 │       ↓                           │       │       │       ↓                            │
 │ Documento de entrada (MATA103)    │       │       │ FAT: pedido → documento de saída   │
 │  ├─► EST (se material)            │       │       │       ├─► NFS-e (TSS / FISA022)    │
 │  ├─► FIS (livros, retenções)      │       │       │       ├─► FIS (livros, ISS, ret.)  │
 │  ├─► FIN contas a pagar (SE2)     │       │       │       └─► FIN contas a receber(SE1)│
 │  └─► ATF (se imobilizado → SN1)   │       │       └────────────────────────────────────┘
 │ EIC (importação) → NF entrada     │       │
 └───────────────────────────────────┘       │
                                             ▼
                 FIN: baixas · bancos/CNAB · conciliação · fluxo de caixa
                                             │
                                             ▼
            CTB: lançamentos por LP (todos os módulos) → balancete → encerramento
                                             │
                                             ▼
               FIS/TAF: SPED Fiscal · EFD-Contribuições · Reinf · ECD/ECF
```

**Ciclos de negócio cobertos:** P2P (*procure to pay*), O2C (*order/contract to cash*), R2R (*record to report*), A2R (*acquire to retire*: ativo) e o ciclo tributário.

---

## 4. Módulos: processo, prática de mercado e controles

Cada módulo segue o mesmo formato: **papel no ERP → processo-alvo → integrações → prática de mercado → controles → parâmetros a decidir**.

### 4.1 Configurador (SIGACFG): base de governança
- **Papel:** estrutura de empresas e filiais, usuários e grupos, acessos, dicionário, parâmetros, menus.
- **Prática de mercado:** acesso por **grupo/perfil**, nunca por usuário isolado. Menus enxutos por função. Usuário nominal (sem usuário compartilhado). Revisão periódica de acessos.
- **Controles:**
  - **Segregação de funções (SoD)** desenhada por matriz (Seção 6), implementada em grupos (`CFGA520`) e usuários (`CFGA510`).
  - Acessos sensíveis concedidos só a quem precisa. Exemplo: o acesso **191** (lançamento contábil manual) só para a controladoria.
  - **Embedded Audit Trail** (menu Ambiente) ligado nas tabelas críticas: clientes, fornecedores, contas bancárias, TES, naturezas, plano de contas, parâmetros.
  - Alteração de parâmetro em produção só com chamado aprovado.
  - **Recertificação trimestral de acessos** pelos gestores.

### 4.2 Gestão de Contratos (SIGAGCT): o coração da receita em serviços
- **Papel:** contratos de venda (e de compra), cronogramas, **medições**, reajustes, aditivos.
- **Processo-alvo:** contrato (`CNTA300`) → planilhas e cronograma → **medição** (`CNTA121`) → encerramento da medição gera o **pedido de venda** → Faturamento.
- **Integrações:** FAT (pedido e nota), FIN (títulos), CTB (receita), PCO (contratos de compra consomem orçamento).
- **Prática de mercado:** todo faturamento recorrente nasce de contrato. Reajuste por índice previsto em contrato. Aditivo formal para qualquer alteração de valor ou prazo. Medição aprovada pelo gestor do contrato **antes** de faturar.
- **Controles:**
  - Medição com aprovação (alçada) e evidência do serviço prestado.
  - Relatório de **contratos vigentes sem medição no mês** (receita não faturada).
  - Relatório de contratos a vencer (90/60/30 dias).
  - Conferência mensal: total medido (GCT) = total faturado (FAT) = receita contabilizada (CTB).
  - Bloqueio de alteração de contrato com medição já faturada.

### 4.3 Faturamento (SIGAFAT) e NFS-e
- **Papel:** pedido de venda, documento de saída, nota fiscal de serviço eletrônica.
- **Processo-alvo:** pedido (`MATA410`, normalmente vindo da medição) → documento de saída (`MATA460A`) → transmissão da **NFS-e** pelo TSS (`FISA022`) → título no SE1.
- **Prática de mercado:** NFS-e transmitida no mesmo dia da emissão. Cancelamento só dentro do prazo da prefeitura e com motivo. Retenções (ISS, IR, PIS, COFINS, CSLL, INSS) calculadas pelo sistema a partir do cadastro do cliente, do produto/serviço e da TES, nunca à mão.
- **Controles:**
  - Pedido faturado **não pode ser alterado**. No ambiente local, `MV_ALTPED = S` permite: recomendado **N**.
  - Conferência diária: notas emitidas × notas autorizadas na prefeitura (monitor do TSS).
  - Sequência de numeração sem buracos. Toda nota cancelada justificada.
  - Crédito do cliente avaliado no pedido (limite e risco no cadastro do cliente).
- **Parâmetros a decidir:** `MV_ALTPED`; `MV_ISS`/`MV_ALIQISS` (natureza e alíquota padrão do ISS; aqui 5%); `MV_DESCISS`/`MV_TPABISS` (como o ISS retido afeta o título); `MV_SPEDURL` (URL do TSS, **vazia** no ambiente local: sem ela não há NFS-e).

### 4.4 Compras (SIGACOM)
- **Papel:** solicitação, cotação, pedido de compra, alçadas, documento de entrada.
- **Processo-alvo:** solicitação → cotação (`MATA150`) → pedido de compra (`MATA121`) → **aprovação por alçada** (`MATA094`) → pré-nota (`MATA140`) → documento de entrada (`MATA103`).
- **Integrações:** EST (materiais), FIS (livros e retenções sobre serviços tomados), FIN (SE2), ATF (bens), CTB, PCO (orçamento).
- **Prática de mercado:** "sem pedido, sem pagamento" (*no PO, no pay*). Três cotações acima de um valor definido. Alçadas por valor e centro de custo. **Recebimento separado de quem compra e de quem paga.**
- **Controles:**
  - Alçadas de aprovação configuradas e testadas (documento bloqueado até aprovar).
  - **Conferência de 3 vias** (*3-way match*): pedido × recebimento × nota, com tolerância de preço e quantidade.
  - Nota de entrada sem pedido só por exceção e com aprovação.
  - Relatório de pedidos aprovados e não recebidos, e de notas lançadas sem pedido.
  - Restringir pedido ao grupo de compras, se houver mais de um comprador (`MV_RESTPED`, hoje **N**).

### 4.5 Estoque e Custos (SIGAEST): enxuto em serviços
- **Papel:** em serviços, normalmente só **materiais de consumo e de aplicação nos contratos**.
- **Processo-alvo:** entrada pelo documento de entrada → requisição ao armazém (`MATA105`) e baixa da pré-requisição (`MATA185`) → movimentos internos (`MATA241`) → **recálculo do custo médio** (`MATA330`) → **virada de saldos** (`MATA280`).
- **Prática de mercado:** custo médio mensal. Inventário rotativo (`MATA270`). Requisição sempre com centro de custo e, quando for o caso, contrato ou projeto, para apropriar o custo do serviço.
- **Controles:**
  - Fechamento mensal pela virada de saldos, que atualiza `MV_ULMES` (hoje **01/01/1997** no ambiente local: estoque nunca fechado).
  - Inventário com divergência tratada e aprovada.
  - Conciliação mensal do estoque (`SB2`) com a conta contábil de estoque.
- **Parâmetros a decidir:** `MV_CUSMED` (hoje **M**, mensal); `MV_RASTRO` e `MV_LOCALIZ` (lote e endereço; em serviços normalmente **N**).

### 4.6 Financeiro (SIGAFIN)
- **Papel:** contas a receber e a pagar, bancos, CNAB, conciliação, fluxo de caixa.
- **Processo-alvo:**
  - **Receber:** título vem do Faturamento → envio da cobrança por CNAB (`FINA150`) → retorno (`FINA200`) → baixas (`FINA070`) → compensações (`FINA330`).
  - **Pagar:** título vem do documento de entrada → borderô e pagamento por CNAB → retorno de pagamentos (`FINA430`) → baixas (`FINA080`/`FINA090`) → compensações (`FINA340`).
  - **Bancos:** movimento bancário (`FINA100`), transferências com aprovação (`FINA620`/`FINA630`), **conciliação bancária** (`FINA380`).
- **Prática de mercado:** pagamento só por CNAB ou API bancária (sem digitação no internet banking). Dupla assinatura ou aprovação no banco. Cadastro bancário do fornecedor alterado só com validação independente (prevenção de fraude). Régua de cobrança.
- **Controles:**
  - **Conciliação bancária diária** e fechamento mensal com saldo do extrato = saldo do sistema = saldo contábil.
  - **Data limite financeira** (`MV_DATAFIN`, hoje **01/01/1980**): avançar a cada fechamento para bloquear lançamentos retroativos.
  - Quem lança o título não aprova nem libera o pagamento.
  - Relatório de alterações no cadastro bancário de fornecedores (via Audit Trail).
  - Aging de contas a receber e provisão para devedores duvidosos.
  - Naturezas financeiras (`FINA010`) padronizadas, base do fluxo de caixa por natureza.
- **Parâmetros a decidir:** `MV_DATAFIN`; `MV_BX10925` (momento da retenção de PIS/COFINS/CSLL: emissão ou baixa); `MV_VENCIRF` (base do vencimento do IRRF); `MV_MULNATR`/`MV_MULNATP` (rateio do título por várias naturezas).

### 4.7 Contabilidade Gerencial (SIGACTB)
- **Papel:** plano de contas, centros de custo, lançamentos, rateios, apuração e demonstrações.
- **Processo-alvo:** calendário contábil (`CTBA010`) → plano de contas (`CTBA020`) e centros de custo (`CTBA030`) → **lançamentos padronizados** (`CTBA080`) usados por todos os módulos → movimentos (`CTBA102`) → rateios (`CTBA270`/`CTBA280`) → balancete (`CTBR040`) → encerramento (`CTBA211`).
- **Prática de mercado:** plano de contas aderente ao **plano referencial da ECD**. Centro de custo obrigatório nas contas de resultado. Lançamento manual só para ajustes, com histórico e documento de suporte. Fechamento em D+5 a D+10 úteis.
- **Controles:**
  - **Calendário contábil bloqueado** depois do fechamento de cada mês.
  - Janela de digitação (`MV_DATADE`/`MV_DATAATE`, hoje 2001–2002 no ambiente local: precisa refletir o período aberto).
  - Acesso 191 (lançamento manual) restrito. Avaliar `MV_PRELAN` (pré-lançamento com aprovação antes de efetivar; hoje **N**).
  - **Conciliações mensais** de razão × auxiliar: clientes (SE1), fornecedores (SE2), bancos, estoque, ativo (SN3), impostos a recolher.
  - Balancete revisado e aprovado pelo contador responsável.
  - Lançamentos manuais acima de um valor com segunda aprovação.

### 4.8 Ativo Fixo (SIGAATF)
- **Papel:** cadastro dos bens (`SN1`), saldos e valores (`SN3`), depreciação, transferências e baixas.
- **Processo-alvo:** entrada pelo documento de entrada ou cadastro (`ATFA012`) → **cálculo mensal da depreciação** (`ATFA050`) → transferências (`ATFA060`) → baixas (`ATFA036`), com aprovação de baixa ou transferência (`ATFA126`) → verificação de integridade (`ATFA100`).
- **Prática de mercado:** política de capitalização (valor mínimo e vida útil por grupo). Plaqueta física. Inventário físico anual. Teste de *impairment* (CPC 01) quando houver indicação. Depreciação contábil separada da fiscal, quando aplicável.
- **Controles:**
  - Depreciação calculada todo mês antes do fechamento contábil. `MV_ULTDEPR` mostra o último cálculo (hoje **01/01/1980**: nunca calculado no ambiente local).
  - Baixa e transferência só com aprovação.
  - Conciliação mensal: saldo da SN3 = saldo das contas de imobilizado e de depreciação acumulada.
  - Inventário físico anual × cadastro, com ajustes aprovados.
- **Pendência conhecida no ambiente local:** os 407 bens usam contas de 10 dígitos (1208…) que **não existem** no plano de contas local. Precisa ser resolvido antes de calcular e contabilizar (ver `ativo-fixo-protheus-local.md`).
- **Parâmetros a decidir:** `MV_CALCDEP` (hoje **0**, mensal); `MV_ATFMOED` (moeda do ativo; hoje **1**).

### 4.9 Livros Fiscais (SIGAFIS) e TAF: obrigações
- **Papel:** livros de entrada e saída, apurações, obrigações acessórias.
- **Processo-alvo:** TES (`MATA080`) bem desenhadas → livros alimentados pelas notas → reprocessamento quando preciso (`MATA930`) → apurações (ICMS `MATA953`, quando houver; **EFD-Contribuições** `FISA001`/`FISA008`) → SPED Fiscal (`SPEDFISCAL`) → **contabilização dos livros** (`MATA997`) → Reinf, ECD e ECF.
- **Em serviços, o peso maior está em:** ISS (próprio e retido), retenções federais (IR, PIS, COFINS, CSLL, INSS) nos serviços tomados e prestados, EFD-Contribuições e EFD-Reinf.
- **Prática de mercado:** TES com nomenclatura e matriz de uso documentadas, criadas só pela área fiscal. Calendário fiscal com responsável por obrigação. Validação no PVA antes de cada entrega.
- **Controles:**
  - **Data de fechamento fiscal** (`MV_DATAFIS`, hoje **01/01/1980**) avançada após cada apuração.
  - Conciliação: impostos apurados = impostos contabilizados = guias pagas.
  - Revisão das retenções sofridas (títulos a receber com retenção × informes dos clientes).
  - **Reforma tributária (IBS/CBS):** cálculo pelo Configurador de Tributos (`FISA170`), com regras por vigência, cClassTrib nos produtos e matriz de cenários. Detalhes, boas práticas e controles em [`configurador-tributos-reforma.md`](configurador-tributos-reforma.md). Integração com o TAF em [`taf-como-funciona.md`](taf-como-funciona.md).

### 4.10 Orçamentos (SIGAPCO)
- **Papel:** orçamento por conta, centro de custo e projeto, com controle do realizado.
- **Processo-alvo:** planilhas de orçamento (`PCOA100`) → simulações (`PCOA200`) → lançamentos (`PCOA050`) → **pontos de bloqueio** nos processos (SC, PC, título a pagar) → acompanhamento orçado × realizado.
- **Prática de mercado:** orçamento anual aprovado e revisões formais. Bloqueio ou alerta quando a despesa ultrapassa o saldo orçado.
- **Controles:** compra acima do orçamento só com aprovação adicional. Relatório mensal de desvios com justificativa dos gestores.
- **Parâmetro a decidir:** `MV_PCOINTE` (integração do PCO com os processos; hoje **2**, a confirmar no Configurador se está desligada).

### 4.11 EIC: importação (quando houver)
- Fluxo, rotinas, tabelas, DUIMP e parâmetros em [`eic-importacao.md`](eic-importacao.md).
- Em empresa de serviços é **eventual** (equipamentos importados para o próprio uso, que viram ativo). Implantar só se houver volume. Senão, tratar a importação pontual com despachante, lançando a NF de importação e o bem diretamente.

---

## 5. Fechamento mensal integrado: ordem e responsáveis

A ordem importa: cada etapa depende da anterior.

| Dia útil | Etapa | Módulo / rotina | Controle de saída |
|---|---|---|---|
| D-2 a D0 | Corte: medições aprovadas, notas emitidas e transmitidas, notas de entrada lançadas | GCT, FAT, COM | Medido = faturado; nenhuma NF pendente no TSS |
| D+1 | Conciliação bancária e baixas pendentes | FIN `FINA380` | Extrato = sistema |
| D+1 | Recálculo do custo médio e virada de saldos | EST `MATA330`, `MATA280` | `MV_ULMES` atualizado |
| D+2 | Depreciação | ATF `ATFA050` | `MV_ULTDEPR` atualizado; SN3 = contábil |
| D+2 | Reprocessamento e apuração fiscal | FIS `MATA930`, `FISA001` | Impostos apurados |
| D+3 | Contabilização dos módulos (off-line, quando houver) e dos livros | CTB, FIS `MATA997` | Nada pendente de contabilizar |
| D+3 | Rateios | CTB `CTBA270`/`CTBA280` | Centros de custo de apoio zerados |
| D+4 | Conciliações razão × auxiliar | CTB × FIN/EST/ATF/FIS | Diferença zero ou justificada |
| D+5 | Balancete, revisão, aprovação | CTB `CTBR040` | Balancete assinado |
| D+5 | **Bloqueios:** calendário contábil, `MV_DATAFIN`, `MV_DATAFIS` | CTB, CFG | Período fechado |

---

## 6. Matriz de controles e segregação de funções

### 6.1 Segregação de funções (SoD): conflitos que não podem estar no mesmo grupo
| Função A | Função B | Risco |
|---|---|---|
| Cadastrar fornecedor / dados bancários | Lançar ou pagar título | Pagamento a fornecedor fictício |
| Criar pedido de compra | Aprovar o mesmo pedido | Compra sem controle |
| Lançar documento de entrada | Liberar pagamento | Pagamento sem conferência |
| Medir contrato | Aprovar a medição | Faturamento indevido |
| Emitir nota de saída | Dar baixa no recebimento | Desvio de recebíveis |
| Lançar contábil manual | Aprovar o fechamento | Ajuste sem revisão |
| Administrar usuários (CFG) | Operar processos de negócio | Autoconcessão de acesso |

### 6.2 Controles-chave (resumo)
| # | Risco | Controle | Tipo | Onde | Frequência | Dono |
|---|---|---|---|---|---|---|
| C01 | Lançamento em período fechado | Calendário contábil + `MV_DATAFIN` + `MV_DATAFIS` + `MV_ULMES` | Preventivo / automático | CTB, FIN, FIS, EST | Mensal | Controladoria |
| C02 | Compra não autorizada | Alçada no PC (`MATA094`) | Preventivo / automático | COM | Por documento | Compras |
| C03 | Pagamento indevido | Conferência de 3 vias + aprovação do pagamento | Preventivo | COM, FIN | Por documento | Financeiro |
| C04 | Fraude no cadastro bancário | Audit Trail + validação independente | Detectivo | CFG, FIN | Semanal | Financeiro |
| C05 | Receita não faturada | Contratos sem medição no mês | Detectivo | GCT | Mensal | Contratos |
| C06 | Nota não autorizada | Monitor do TSS | Detectivo | FAT | Diário | Faturamento |
| C07 | Saldo bancário divergente | Conciliação bancária | Detectivo | FIN | Diário | Tesouraria |
| C08 | Razão ≠ auxiliar | Conciliações mensais | Detectivo | CTB | Mensal | Contabilidade |
| C09 | Imposto errado | TES controladas pelo fiscal + conciliação de impostos | Preventivo / detectivo | FIS | Mensal | Fiscal |
| C10 | Acesso indevido | Matriz SoD + recertificação | Preventivo / detectivo | CFG | Trimestral | TI + gestores |
| C11 | Ativo sem depreciação ou baixa sem aprovação | Cálculo mensal + aprovação de baixa (`ATFA126`) | Preventivo | ATF | Mensal | Patrimônio |
| C12 | Despesa acima do orçamento | Bloqueio do PCO | Preventivo | PCO | Por documento | Controladoria |
| C13 | Customização sem controle | Fluxo de desenvolvimento com revisão, testes e versionamento (skill `protheus-dev-local`, git) | Preventivo | TI | Por mudança | TI |

---

## 7. Migração de dados e virada

| Objeto | O que migrar | Validação |
|---|---|---|
| Cadastros | Clientes, fornecedores, produtos/serviços, naturezas, centros de custo, plano de contas, bancos | Saneamento antes da carga (duplicados, CNPJ inválido); amostragem pelas áreas |
| Contratos | Contratos vigentes com saldo a medir e cronograma | Total contratado e saldo a medir = legado |
| Financeiro | Títulos em aberto (receber e pagar), com vencimento original | Total em aberto = razão de clientes e fornecedores na data de corte |
| Ativo | Bens com valor de aquisição, depreciação acumulada e data de início | SN3 = saldo contábil do imobilizado |
| Contábil | Saldos iniciais por conta e centro de custo | Balancete de abertura = balancete final do legado |
| Estoque | Saldo e custo por armazém | Valor total = conta de estoque |

**Ferramentas de carga:** MILE (importador do Protheus, ver `mile-importador.md`) ou ExecAuto das rotinas padrão. Nunca `INSERT` direto nas tabelas, porque pula validações e integrações.

**Checklist de virada:** legado congelado → carga → conciliação legado × Protheus → *go/no-go* do comitê → liberação dos acessos de produção.

---

## 8. Customizações: critérios

Seguem a ordem da Seção 1 (padrão → parâmetro → cadastro → PE → fonte). Cada customização aprovada deve ter:
1. Justificativa e dono de negócio.
2. Especificação.
3. Desenvolvimento pelo fluxo da skill `protheus-dev-local`: skills oficiais TOTVS, CP1252, revisão de código, compilação com confirmação.
4. Teste em homologação.
5. Versão no git.
6. Documentação ProtheusDOC.

**Inventário de customizações** mantido e revisado a cada atualização de release (lição da virada 2510: relatórios descontinuados e RPO preso após patch).

---

## 9. Riscos do projeto

| Risco | Mitigação |
|---|---|
| *Key users* sem tempo para o projeto | Dedicação formal (mínimo de 50% nas fases 3 a 5), acordada com os gestores |
| Excesso de customização | Comitê aprova cada gap; meta de no máximo X customizações |
| Cadastros sujos migrados | Saneamento como entregável da fase 4 |
| Fiscal de serviços (ISS por município, retenções) mal parametrizado | Testes por município e cenário de retenção com o fiscal e a contabilidade |
| Reforma tributária no meio do projeto | Acompanhar as atualizações da release; janela de testes legais no cronograma |
| Primeiro fechamento atrasado | Fechamento-teste na fase 5 e operação assistida no primeiro mês |

**Cronograma referencial** (empresa de serviços de porte médio, Backoffice completo): Iniciação + Diagnóstico 3 a 4 semanas · Desenho 4 a 6 · Construção 6 a 8 · Testes 4 · Treinamento 2 · Virada e operação assistida 4 a 8. **Total: 6 a 8 meses.**

---

## 10. Como usar o ambiente local neste estudo

O Protheus local serve de **laboratório** para validar o desenho antes de propor:

| Achado no ambiente local | Ação sugerida (com pedido do Robson) |
|---|---|
| Nenhum período fechado (`MV_DATAFIN`/`MV_DATAFIS` em 1980, `MV_ULMES` em 1997, `MV_ULTDEPR` em 1980) | Simular um fechamento mensal completo (Seção 5) |
| `MV_ALTPED = S` (pedido faturado pode ser alterado) | Testar o efeito de mudar para N |
| `MV_SPEDURL` vazio | Sem TSS não há NFS-e; configurar o TSS para testar o O2C completo |
| Contas dos bens (1208…) fora do plano local | Resolver antes de testar depreciação e contabilização |
| Massa de testes de contratos e títulos | Criar contratos fictícios próprios para testar medição → faturamento → recebimento (dados de contratos reais não entram nos estudos) |
| Janela contábil `MV_DATADE`/`MV_DATAATE` em 2001–2002 | Ajustar para o período de teste |

**Próximos passos sugeridos:**
1. Validar este estudo com as áreas (financeiro, fiscal, contabilidade, contratos).
2. Detalhar o blueprint de um ciclo por vez, começando pelo **O2C de serviços** (contrato → medição → NFS-e → recebimento → contabilização).
3. Executar o ciclo no ambiente local como prova de conceito.
