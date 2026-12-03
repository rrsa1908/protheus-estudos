# Oferta de serviço: Reforma Tributária no Protheus (implantação e sustentação)

Documento-base para iniciar um projeto ou um atendimento recorrente. Ele junta o que já estudamos e montamos:
- `configurador-tributos-reforma.md`: estrutura, CBS/IBS, RAD, controles e cenários;
- `configurador-tributos-formulas.md`: fórmulas de base e alíquota;
- `taf-como-funciona.md`: TSI, eventos e Reinf;
- `obrigacoes-fiscais-implantacao.md`: simulação em 3 níveis;
- `tools/diagnostico/auditar_configurador.sql`: auditoria C01–C12.

Valores, alíquotas e prazos legais são **sempre** confirmados pelo fiscal ou contador do cliente e pela legislação vigente. A consultoria configura, testa e evidencia; a decisão tributária é do cliente.

---

## 1. Duas ofertas que se completam

| | **A. Projeto de adequação (implantação)** | **B. Sustentação recorrente** |
|---|---|---|
| Para quem | Cliente que ainda não destaca CBS/IBS, ou que destaca de forma incompleta | Cliente já adequado (por nós ou por outro) |
| Formato | Escopo fechado, fases e aceite | Mensalidade com franquia de horas e catálogo de serviços |
| Duração típica | 6 a 10 semanas (uma empresa, até 3 filiais, serviços) | Contrato anual, renovável |
| Resultado | Regras 2026 em produção, virada 2027 preparada, controles ligados | Regras sempre na vigência certa, conferência mensal, mudanças legais absorvidas |
| Porta de entrada | **Diagnóstico** (fase 0), que pode ser vendido sozinho | Diagnóstico de entrada, se o cliente vier de outro fornecedor |

O caminho natural é **Diagnóstico → Projeto A → Sustentação B**. A transição 2026–2033 muda as regras todo ano, e isso justifica o serviço recorrente.

---

## 2. Projeto A: adequação à reforma (fases)

Segue o tema **tributos** do método (`metodo/catalogo.json`), integrado aos temas *obrigacoes* e *taf*.

| Fase | Objetivo | Atividades principais | Entregáveis | Ferramentas que já temos |
|---|---|---|---|---|
| **0. Diagnóstico** (1–2 sem.) | Saber onde o cliente está | Versão do RPO/expedição; `MV_RTC55`; tributos e regras atuais (F2E/F2B); quem calcula PIS, COFINS e ISS (TES × Configurador); produtos sem cClassTrib; TSS e NFS-e do município; TAF em uso? | Relatório de diagnóstico com lacunas e riscos; proposta da fase 1 em diante | `auditar_configurador.sql` (C01–C12), `o2c_servicos.sql`, `data-dictionary-lookup`, skill `ambiente-cloud` |
| **1. Atualização** (1 sem.) | Base técnica pronta | Patches e expedição contínua (inclusive Backoffice dez/2026 para o RAD); UPDDISTR; tabela cClassTrib (CKB) | Ambiente de homologação atualizado, com evidência | `aplicar_lote.sh`, `upd_lote.sh`, procedimento 28/11/2026 |
| **2. Desenho** (1 sem.) | Decidir com o fiscal | Mapa operação × CST/cClassTrib; fórmula da base (serviços: ISS, PIS, COFINS); RAD sim/não; nomenclatura; ordem de dependência | **Matriz de regras aprovada** pelo fiscal (memória de cálculo assinada, controle T04) | `configurador-tributos-formulas.md` |
| **3. Configuração** (1–2 sem.) | Montar em homologação | Tributos (F2E), perfis (F20–F26), base (F27), alíquota (F28), escrituração (CJ2), regras (F2B) com vigência; regra financeira, se houver RAD; cadastro cClassTrib nos produtos | Regras configuradas; carga de cClassTrib conferida | `gerar_layout.ps1`, `validar_carga.sql` |
| **4. Testes** (1–2 sem.) | Provar o cálculo | Matriz R01–R10; conferência `FISSV022`; NFS-e com IBS/CBS no TSS (ambiente 2); TSI → `C35`; eventos no Monitor (TAFA635) | Roteiro executado com evidências; aceite do fiscal | `simular_obrigacoes.sql` (S01–S10), testes F01–F10 |
| **5. Produção** (1 sem.) | Virar com segurança | Replicar regras; ligar Audit Trail (T02); restringir FISA170 (T01); primeira emissão acompanhada | Ata de virada; controles T01–T08 ativos | checklist de virada (`obrigacoes-fiscais-implantacao.md`) |
| **6. Operação assistida** (2–4 sem.) | Estabilizar | Primeira conferência mensal; ajustes; repasse para a sustentação | Relatório de encerramento; base de conhecimento do cliente | — |

**Marco obrigatório dentro do projeto:** a regra de 2027, com vigência em 01/01/2027, `CJ2_STOTNF = 6` e PIS/COFINS desligados, fica **configurada e testada (cenário R08) antes de dezembro**, mesmo que o projeto comece em 2026.

### Premissas e fora de escopo (para a proposta)
- O cliente indica um responsável fiscal com autoridade para aprovar a matriz de regras.
- O cliente disponibiliza um ambiente de homologação que é cópia da produção.
- Ficam **fora do escopo**, cotados à parte:
  - customizações ADVPL/TLPP;
  - saneamento de cadastro em massa acima de um volume combinado;
  - implantação do TAF do zero;
  - outras empresas do grupo.
- A consultoria **não transmite** obrigação em produção sem autorização formal e não define a tese tributária.

---

## 3. Oferta B: sustentação recorrente

### 3.1 Rotinas incluídas (calendário fixo)

| Quando | Rotina | Base |
|---|---|---|
| Todo mês, até o dia 5 útil | **Conferência mensal**: `FISSV022` × apuração × contabilidade × TAF `C35` | Controle T05 |
| Todo mês | Produtos ativos sem cClassTrib; notas sem CBS/IBS onde deveria haver | Controles T06 e T07 |
| Todo mês | Monitor de Eventos sem pendência (condição para a dispensa em 2026) | Controle T08 |
| Todo mês | Auditoria do Configurador (C01–C12) e relatório de alterações (Audit Trail) | Controles T01 e T02 |
| Mensal ou quinzenal | Leitura da expedição contínua e das notas técnicas; avaliação de impacto | Boletim ao cliente |
| Por evento legal | Nova regra com vigência (2027, 2029, 2030, 2031, 2032, 2033) testada **antes** da data | Controle T03, matriz R01–R10 |
| Trimestral | Reunião de saúde fiscal: indicadores, riscos, roadmap da transição | Relatório executivo |

### 3.2 Catálogo de serviços sob demanda (consomem a franquia)
- Nova operação, produto ou exceção (redução, isenção, regime específico).
- Ativação do RAD com um cliente ou fornecedor.
- Aplicação de patch ou expedição em homologação, com reteste.
- Análise de divergência (nota × apuração × TAF).
- Apoio em fiscalização ou auditoria: memória de cálculo e evidências.
- Treinamento de novos usuários fiscais.

### 3.3 Níveis de serviço (modelo)

| Prioridade | Exemplo | Primeiro retorno | Solução ou contorno |
|---|---|---|---|
| P1 – crítica | Faturamento parado por regra; rejeição em massa da NFS-e | 2 h úteis | 1 dia útil |
| P2 – alta | Cálculo errado em parte das notas; evento rejeitado perto do prazo | 4 h úteis | 3 dias úteis |
| P3 – normal | Nova regra ou exceção; dúvida de conferência | 1 dia útil | Combinado |
| P4 – planejada | Virada anual; melhorias | — | Cronograma |

### 3.4 Pacotes (sem preço; preencher na proposta)

| Pacote | Para quem | Inclui |
|---|---|---|
| **Essencial** | Uma empresa, poucas operações | Rotinas 3.1 mensais + boletim + virada anual; franquia pequena |
| **Gestão** | Várias filiais ou serviços com retenções | Essencial + RAD + reunião trimestral + franquia média |
| **Completo** | Grupo, com TAF e várias obrigações | Gestão + obrigações (Reinf, EFD, eventos) + plantão no fechamento |

As horas não usadas no mês podem acumular por um prazo curto (ex.: 1 mês). O excedente é cobrado pela tabela.

---

## 4. Papéis (RACI resumido)

| Atividade | Consultoria | Fiscal do cliente | TI do cliente | Gestor |
|---|---|---|---|---|
| Definir tratamento tributário | C | **A/R** | — | I |
| Configurar regras | **R** | A | C | I |
| Aplicar patch/UPDDISTR | R | I | **A** | I |
| Testes e aceite | R | **A** | C | I |
| Conferência mensal | **R** | A | — | I |
| Transmissão em produção | C | **A/R** | C | I |

---

## 5. Riscos que a proposta deve declarar

| Risco | Mitigação |
|---|---|
| Legislação ou leiaute muda no meio do projeto | Regras por vigência; boletim; aditivo previsto |
| Duas fontes de cálculo (TES/customização × Configurador) | Diagnóstico C01–C12; regra "uma fonte por tributo" |
| Cadastro sem cClassTrib | Carga validada antes da virada (T06) |
| Município ou TSS sem suporte à NFS-e com IBS/CBS | Verificar na fase 0; plano de contingência |
| Cliente não aprova a matriz a tempo | Marco contratual; o projeto pausa sem penalidade para a consultoria |
| Virada 2027 sem teste | Marco obrigatório R08 antes de dezembro |

---

## 6. Kit de início (primeira semana de qualquer atendimento)

1. Ficha do ambiente e perfil cloud: skill `ambiente-cloud`, `conectar_cloud.ps1 -Acao Testar`.
2. Diagnóstico somente leitura:
   - `auditar_configurador.sql`;
   - `o2c_servicos.sql` com `-v SUF= FIL= DATA=`;
   - parâmetros `MV_RTC55` e `MV_TIPIMP`;
   - versão do RPO.
3. Reunião com o fiscal: escopo de operações, RAD, cronograma, aprovador.
4. Relatório de diagnóstico e proposta da próxima fase (A) ou do pacote (B).

## 7. Próximos passos para virar produto
- Incluir as fases e as rotinas da sustentação no catálogo do método (`metodo/catalogo.json`, tema *tributos*) e gerar o portal de novo.
- Modelo de relatório de diagnóstico e de relatório mensal de conferência.
- Montar no ambiente local um "cliente-modelo" de serviços com CBS/IBS 2026 e 2027 configurados, para servir de demonstração e de laboratório de testes da matriz R01–R10.
