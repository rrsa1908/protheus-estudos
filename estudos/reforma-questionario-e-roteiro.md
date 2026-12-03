# Reforma Tributária no Protheus: questionário de levantamento e roteiro de atuação

Complementa `projeto-reforma-tributaria-servico.md` (a oferta) e `configurador-tributos-reforma.md` (a técnica).
- O **questionário** é aplicado na fase 0 (diagnóstico), em reunião com o fiscal, a TI e o financeiro do cliente.
- O **roteiro** diz o que fazer, em que ordem, e o que entregar em cada passo.

Legenda da coluna "Por quê": o que a resposta decide no projeto.

---

## Parte 1 – Questionário de levantamento

### Bloco A – Empresa e operação (fiscal / gestor)
| # | Pergunta | Por quê |
|---|---|---|
| A01 | Quantas empresas, filiais e CNPJs estão no Protheus? Em quais UFs e municípios? | Dimensiona o escopo e os perfis de origem/destino |
| A02 | Regime de apuração: Lucro Real, Presumido ou Simples? Há empresas em regimes diferentes? | Define crédito, PIS/COFINS atual e tratamento do Simples (R05) |
| A03 | O que a empresa vende: só serviços, serviços e mercadorias, locação? Quais os principais? | Monta a matriz de operações e os cClassTrib |
| A04 | Há serviços com redução de alíquota ou regime específico (saúde, educação, profissões regulamentadas, financeiros, imobiliário)? | Perfis de exceção e redução (R03) |
| A05 | Quem são os clientes: empresas, órgãos públicos, pessoas físicas, exterior (exportação de serviço)? | Destino, consumidor final (R02), imunidade e exportação |
| A06 | Quais serviços a empresa **contrata** com relevância (terceiros, aluguel, energia, telecom)? | Crédito na entrada (R06) |
| A07 | Volume mensal de notas de saída e de entrada | Teste de desempenho e esforço de conferência |
| A08 | Há contratos de longo prazo com preço fixo? Como será tratado o CBS/IBS "por fora" a partir de 2027? | Impacto comercial; revisão de contratos e do GCT |
| A09 | Algum cliente pediu ou pedirá o **RAD** (recolhimento pelo adquirente)? | Ativa regra financeira e `MV_TIPIMP` (R09) |
| A10 | Quem é o responsável fiscal que **aprova** as regras? Há assessoria tributária externa? | Aprovador da matriz (controle T04) |

### Bloco B – Situação no Protheus (TI / fiscal)
| # | Pergunta | Por quê |
|---|---|---|
| B01 | Release, data do RPO e última expedição contínua aplicada | Pré-requisito: CBS/IBS, `C35`, RAD (dez/2026) |
| B02 | Há ambiente de homologação cópia da produção? Quando foi atualizado? | Onde testar |
| B03 | O Configurador de Tributos (FISA170) já é usado? Para quais tributos? | Uma fonte por tributo; ordem de dependência |
| B04 | ISS, PIS, COFINS e retenções são calculados pela TES, pelo Configurador ou por customização? | Fórmula da base; risco de cálculo duplicado |
| B05 | Há customizações ou pontos de entrada no cálculo fiscal, na NF ou no financeiro? Quais? | Revisão de código; risco de quebra |
| B06 | `MV_RTC55` está preenchido? A tabela cClassTrib (`CKB`) foi importada? | Reforma ativa e base de classificação |
| B07 | Os produtos e serviços têm cadastro limpo (tipo, NCM/NBS, código de serviço)? Quantos estão ativos? | Esforço de saneamento do cClassTrib (T06) |
| B08 | Quem emite a NFS-e: TSS, integração própria ou emissor da prefeitura? O município já aceita o leiaute nacional com IBS/CBS? | Viabilidade da transmissão; contingência |
| B09 | O TAF é usado? Para quais obrigações (Reinf, EFD, eventos)? O Smart Schedule e o TSS estão ativos? A empresa **emite ou recebe NF-e** (modelo 55) com situações que geram evento da reforma: bem para o imobilizado, crédito presumido, nota de crédito, perda em transporte? | Integração `C35` e Monitor de Eventos (R10); escopo dos eventos (`manuais/taf-monitor-eventos-reforma.md`) |
| B10 | Como o acesso é feito: cloud TOTVS, on-premise, VPN? Teremos usuário próprio? | Perfil de ambiente (skill `ambiente-cloud`) |

### Bloco C – Financeiro e contabilidade
| # | Pergunta | Por quê |
|---|---|---|
| C01 | A duplicata deve nascer com o mesmo total da NF a partir de 2027? | `CJ2_STOTNF = 6` (R08) |
| C02 | Quais retenções existem hoje (ISS, IR, PIS/COFINS/CSLL, INSS)? Como aparecem no título? | Convivência com CBS/IBS (R04) |
| C03 | Há contas contábeis e lançamentos padrão (LP) para CBS, IBS UF e IBS municipal? | Contabilização dos novos tributos |
| C04 | Como é feita hoje a conciliação fiscal × contábil? | Base da conferência mensal (T05) |

### Bloco D – Governança e prazos
| # | Pergunta | Por quê |
|---|---|---|
| D01 | Quem pode alterar regras fiscais hoje? Há Audit Trail ligado? | Controles T01 e T02 |
| D02 | Os eventos da reforma de 2026 estão sendo enviados? | Condição para a dispensa de recolhimento (T08) |
| D03 | Há janela de congelamento (fechamento, sazonalidade) em que não podemos mexer? | Cronograma da virada |
| D04 | A regra de 2027 já está configurada e testada? | Urgência: prazo até 01/01/2027 |
| D05 | Qual o modelo desejado: projeto pontual, sustentação mensal ou os dois? | Proposta comercial |

### Documentos a pedir antes da reunião
- Lista de filiais (CNPJ, UF, município).
- Relação dos serviços e produtos vendidos, com faturamento dos últimos 12 meses por item (só para priorizar).
- Exemplos de NFS-e e de NF de entrada típicas.
- Parecer da assessoria tributária, se houver.
- Lista de customizações fiscais.

---

## Parte 2 – Roteiro de atuação (passo a passo)

### Passo 1 – Pré-venda (1 reunião)
1. Apresentar a oferta: diagnóstico → adequação → sustentação.
2. Enviar o questionário (Parte 1) e a lista de documentos.
3. Combinar acesso ao ambiente e o responsável fiscal.
**Entrega:** proposta do diagnóstico (preço fechado).

### Passo 2 – Diagnóstico (1 a 2 semanas)
1. Conectar no ambiente (skill `ambiente-cloud`, ação Testar). Tudo **somente leitura**.
2. Rodar:
   - `auditar_configurador.sql` (C01–C12);
   - `o2c_servicos.sql` (Q01–Q14);
   - consultas de `MV_RTC55`, `MV_TIPIMP`, versão do RPO e produtos sem cClassTrib.
3. Aplicar o questionário em reunião (fiscal, TI, financeiro).
4. Cruzar as respostas com o que a base mostra. As divergências viram riscos.
**Entrega:** relatório de diagnóstico (situação, lacunas, riscos, esforço) e proposta do projeto.

### Passo 3 – Atualização técnica (1 semana)
1. Em homologação: patches, expedição contínua e UPDDISTR (procedimento de 28/11/2026).
2. Importar a tabela cClassTrib (CKB).
3. Reconectar o TDS ou reiniciar o AppServer depois do patch.
**Entrega:** evidência das versões aplicadas.

### Passo 4 – Desenho com o fiscal (1 semana)
1. Montar a **matriz de regras**: operação × cClassTrib × CST × base × alíquota × vigência.
2. Definir a fórmula da base para serviços (ISS, PIS, COFINS na convivência).
3. Decidir sobre o RAD, a nomenclatura (`CBS-GERAL-2026`…) e a ordem de dependência.
**Entrega:** matriz **assinada** pelo fiscal (T04).

### Passo 5 – Configuração (1 a 2 semanas)
1. Tributos (F2E), perfis (F20–F26), base (F27), alíquota (F28), escrituração (CJ2) e regras (F2B) de 2026.
2. Regras de 2027 com vigência em 01/01/2027 e `CJ2_STOTNF = 6`.
3. Carga de cClassTrib nos produtos, com `gerar_layout.ps1` e `validar_carga.sql`.
**Entrega:** configuração documentada (print ou export de cada regra).

### Passo 6 – Testes (1 a 2 semanas)
1. Executar os cenários R01–R10 com evidência: nota, `FISSV022`, título, `C35` e evento.
2. NFS-e e eventos **somente em ambiente de testes** (ambiente 2).
3. Corrigir e reexecutar até o aceite.
**Entrega:** roteiro executado e aceite do fiscal.

### Passo 7 – Produção (1 semana)
1. Replicar as regras.
2. Ligar o Audit Trail e restringir o FISA170 (T01 e T02).
3. Acompanhar as primeiras emissões.
**Entrega:** ata de virada e controles ativos.

### Passo 8 – Operação assistida e entrada na sustentação (2 a 4 semanas)
1. Fazer a primeira conferência mensal completa (T05–T08).
2. Repassar o conhecimento ao cliente e abrir o contrato de sustentação.
**Entrega:** relatório de encerramento e calendário da sustentação.

### Passo 9 – Sustentação (contínuo)
1. **Todo mês:** conferência T05–T08, auditoria C01–C12, alterações do Audit Trail, boletim de expedição e legislação.
2. **A cada mudança legal** (2027, 2029–2033): nova regra com vigência, testada antes da data.
3. **A cada trimestre:** reunião de saúde fiscal.

---

## Atalho para cliente com pressa (prontidão 2027)
Para quem chega em dezembro de 2026 sem nada pronto:
1. Diagnóstico expresso: só os blocos B e C e as consultas.
2. Atualizar o ambiente.
3. Configurar as regras de 2027.
4. Testar R01, R04, R08 e R10.
5. Virar.

Depois, completar o restante pelo roteiro normal.
