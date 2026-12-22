# Reforma Tributária no Protheus: mapa da jornada, riscos e armadilhas

Documento-mestre: junta num só lugar o que está espalhado nos estudos, organizado pela ordem em que a jornada acontece. Para cada armadilha, diz **como evitar** e **como perceber** se ela aconteceu.

Use assim:
- **antes de cada fase:** ler a fase aqui e passar pelo **portão** (go/no-go);
- **na proposta e no kickoff:** usar as regras de ouro e os riscos da fase 0;
- **na sustentação:** revisar o calendário (seção 4) todo mês.

Os detalhes técnicos continuam nos estudos de origem (coluna "Ver"). Quando um estudo ganhar uma armadilha nova, ela entra também aqui.

Versão 1.1 – 03/12/2026.

---

## 1. Regras de ouro (valem em toda a jornada)
1. **A decisão tributária é do cliente.** A consultoria configura, testa e evidencia; o fiscal aprova por escrito a matriz e a memória de cálculo (T04).
2. **Uma fonte de cálculo por tributo:** TES **ou** Configurador, nunca os dois.
3. **Mudança legal = nova vigência**, nunca edição da regra vigente.
4. **Dependências primeiro:** tributo que entra na base de outro é configurado e testado antes.
5. **Nada em produção sem passar pela matriz de testes** (R01–R10), com evidência.
6. **Toda data de corte é conferida duas vezes antes de gravar.** Algumas não têm volta: ver A33.
7. **Ambiente certo, transmissão em teste:** ambiente de transmissão = 2 até o aceite; nunca 1 em teste.
8. **Patch exige pré-requisito:** desde 07/12/2026, AppServer, WebApp, PO-UI e LIB atualizados, **LIB por último**.
9. **Somente leitura no banco do cliente**, salvo pedido formal; nada de dado real no git ou nos documentos.
10. **Tudo documentado no padrão** `modelos/manual-consultor-modelo.md`, com o status de validação honesto.

---

## 2. Armadilhas por fase da jornada

Legenda de **gravidade**: 🔴 para a operação ou gera passivo · 🟠 gera retrabalho ou erro de valor · 🟡 atrapalha.

### Fase 0 – Contrato e governança
| ID | Armadilha | Gravidade | Como evitar | Como perceber | Ver |
|---|---|---|---|---|---|
| A01 | Consultoria assume a tese tributária | 🔴 | Premissa em contrato; matriz assinada pelo fiscal | Regra sem aprovação registrada | projeto-reforma-tributaria-servico §2 |
| A02 | Sem aprovador fiscal nomeado; o projeto trava | 🟠 | Pergunta A10 do questionário; marco contratual | Matriz parada há mais de 1 semana | reforma-questionario-e-roteiro |
| A03 | Legislação ou leiaute muda no meio do projeto | 🟠 | Regras com vigência; aditivo previsto; boletim | Nota técnica ou expedição nova | projeto §5 |
| A04 | Escopo inclui customização ou outras empresas sem cotar | 🟡 | "Fora do escopo" explícito na proposta | Pedido fora da matriz | projeto §2 |
| A05 | Dispensa de recolhimento de 2026 perdida | 🔴 | Obrigações acessórias em dia, inclusive os eventos das NF-e (T08). **Serviços:** o Monitor só trata NF-e 55; os eventos aparecem nas NF-e **recebidas** (211130, 211110, 211128, 211124) | Monitor de Eventos com pendências | taf-como-funciona §7; manuais/taf-monitor-eventos-reforma |

### Fase 1 – Ambiente e atualização
| ID | Armadilha | Gravidade | Como evitar | Como perceber | Ver |
|---|---|---|---|---|---|
| A10 | **LIB aplicada sem AppServer/WebApp/PO-UI** → bloqueio de uso | 🔴 | Ordem: AppServer → WebApp → PO-UI → LIB | Alerta no login; sistema bloqueado | procedimentos-202612-artefatos |
| A11 | Patch nova recusada por falta dos artefatos de 07/12 | 🟠 | Questionário B01; checar as versões antes | Erro na aplicação da patch | idem |
| A12 | Facilitador (tela PO-UI) abre cinza | 🟡 | Aplicar o pacote de Apps PO-UI completo | `http-root\app-root` sem os apps fiscais | idem §1 |
| A13 | Compilação "dá OK" e não entra no RPO | 🟠 | Reconectar o TDS ou reiniciar o AppServer depois de patch | Fonte velho rodando | blacktdn-protheus |
| A14 | Patch aplicada com RPO em uso | 🟠 | Modo exclusivo (sem jobs/REST) | Erro de RPO em uso | procedimentos-20261128 |
| A15 | Dois lotes de UPDDISTR ao mesmo tempo | 🔴 | Trava `upd_lote.lock`; um UPDDISTR por pacote | Dicionário inconsistente | procedimentos-20261128 |
| A16 | Sem homologação igual à produção | 🟠 | Questionário B02; cópia recente | Teste passa e produção falha | questionário |
| A17 | RPO inchado após muitas patches | 🟡 | Desfragmentar na janela | RPO acima de 1,5 GB | procedimentos-202612-artefatos |
| A18 | Máquina sem memória (Protheus + SQL + navegador) | 🟡 | Fechar o que não usa; 16 GB+ para o laboratório | Lentidão, CPU a 100% | — |

### Fase 2 – Desenho (decisões com o fiscal)
| ID | Armadilha | Gravidade | Como evitar | Como perceber | Ver |
|---|---|---|---|---|---|
| A20 | Base de serviços copiada do exemplo de mercadoria (ICMS) | 🔴 | Para serviço, a base considera o **ISS**; montar com o fiscal | Base diferente da memória de cálculo | configurador-tributos-reforma §4 |
| A21 | Produto ou serviço sem cClassTrib | 🔴 | Saneamento antes de emitir (T06) | Consulta mensal T06 | idem §6 |
| A22 | Fato gerador do RAD não decidido antes de configurar | 🟠 | Tabela de decisão do manual | Campos `CJ2_STOTNF`/`FKK_VLNOTA` incoerentes | manuais/tributos-rad-ibs-cbs §3 |
| A23 | Exceções viram centenas de perfis | 🟡 | Perfil genérico + exceções nomeadas | Muitas regras quase iguais | configurador-tributos-reforma §6 |
| A24 | Alíquota de um ano usada no teste do outro | 🟠 | Declarar o ano em cada exemplo (2026: 0,9%/0,1%; 2027: valores próprios) | Valores do teste não batem | manual RAD §6 |
| A25 | Modo de compartilhamento decidido depois do cadastro (ex.: CIO exclusiva com F20–F26 compartilhadas, combinação proibida) | 🟠 | Decidir o modo de F20–F26, CIO e SX5 antes de cadastrar em várias filiais | Regra que funciona numa filial e não na outra | configurador-tdn-p12-temas §2.7 |
| A26 | Redutor de compra governamental na redução genérica (`F28_REDALI`) em vez do mecanismo documentado (`COMPRA_GOV` + `F28_REDADC`) | 🟠 | Seguir o TDN "Compra Governamental" e conferir os campos do XML | Valor certo, mas XML sem os campos de compra governamental | compras-governamentais-ibs-cbs-2027 §2.1 |
| A27 | Tributo da TES dependendo de tributo do Configurador (ex.: IBS/CBS na base do ISS calculado pela TES) | 🔴 | A dependência só vai da TES para o Configurador; se precisar, levar os dois para o Configurador | Base do ISS/ICMS sem o IBS/CBS | configurador-tdn-p12-temas §2.6 |

### Fase 3 – Configuração do cálculo
| ID | Armadilha | Gravidade | Como evitar | Como perceber | Ver |
|---|---|---|---|---|---|
| A30 | Imposto em dobro (TES + Configurador) | 🔴 | Uma fonte por tributo; revisar a TES e o `F2C` | Auditoria C01–C12 | configurador-tributos-formulas §10 |
| A31 | Base errada porque a dependência foi criada depois | 🟠 | Ordem de dependência | `VAL:`/`BAS:` apontando para regra errada | idem §7 |
| A32 | Regra vigente editada → histórico perdido | 🟠 | Nova regra com vigência | C06 (sobreposição) | idem |
| A33 | **Data final gravada antes da correta no "Altera Regra em Lote"** → regras somem do facilitador | 🔴 | Conferir a data; gerar sempre o Excel de conferência | "Não existem Regras para atualizar" | configurador-tributos-reforma §6.5 |
| A34 | Código de origem fora da lista recomendada | 🟠 | Usar os códigos recomendados (C02/C03) | Regra para depois de uma atualização | configurador-tributos-formulas |
| A35 | Uma regra de alíquota por município | 🟡 | `I:ALQ_SERVICO` | Dezenas de regras de ISS | idem |
| A36 | Regra sem escrituração (`CJ2`) | 🟠 | Escrituração em toda regra (C04) | Livro, CST ou total errados | idem |
| A37 | "Limpar" na fórmula apaga a definição | 🟡 | Não usar "Limpar" em regra pronta | Fórmula vazia | idem |
| A38 | Diferença de centavos | 🟡 | `F2B_RND` com o fiscal | SPED diverge | idem |
| A39 | Regra não aplica (perfil ou vigência) | 🟠 | Conferir perfis e data inicial | Nota sem o tributo (T07) | configurador-tributos-reforma §8 |

### Fase 4 – Financeiro e RAD
| ID | Armadilha | Gravidade | Como evitar | Como perceber | Ver |
|---|---|---|---|---|---|
| A40 | **`CJ2_STOTNF = 6` com `FKK_VLNOTA = 2` em competência** → tributo duas vezes no título | 🔴 | Conferir os dois campos juntos | Auditoria C10 | manual RAD §8 |
| A41 | Pagar com competência usando `CJ2_STOTNF = 6` (o certo é 5) | 🟠 | Tabela de decisão do manual | Título do fornecedor com os tributos | manual RAD §3 |
| A42 | Tipos do RAD fora do `MV_TIPIMP` ou da tabela 05 | 🟠 | Incluir `CBS`/`IBE`/`IBM` (caixa) no parâmetro; `CB-`/`BE-`/`BM-` só precisam existir na tabela 05 (tipos com "-" entram sozinhos) | Tipo não aparece no `FKL_TIPO` | idem (v1.1) |
| A48 | Regra de Título do RAD sem Participante/Loja | 🔴 | Preencher com o fornecedor do órgão arrecadador | No Pagar, TX sai em nome do fornecedor da nota | manual RAD §8 |
| A43 | Título de RAD esperado no `FINA040`/`FINA050` | 🟡 | RAD só pelo `MATA103`/`MATA461` | Título sem tributo | idem |
| A44 | Regra financeira alcança quem não tem acordo de RAD | 🔴 | Perfil de participante restrito | Títulos de tributo para cliente sem acordo | idem |
| A45 | Retenções atuais confundidas com RAD | 🟠 | Retenção (IR, CSRF, INSS, ISS) ≠ RAD | Valor líquido errado (Q12) | o2c-servicos-blueprint |
| A46 | Novos tributos sem conta e sem LP | 🟠 | Plano de contas e LP com a Variável CTB | Lançamento sem conta | configurador-tributos-reforma §5 |
| A47 | TES sem duplicata → serviço faturado sem cobrança e cliente fora do TAF | 🔴 | `F4_DUPLIC` revisado | Q14 | o2c-servicos-blueprint §8 |

### Fase 5 – Dados e cadastros
| ID | Armadilha | Gravidade | Como evitar | Como perceber | Ver |
|---|---|---|---|---|---|
| A50 | Carga só com campos obrigatórios (integrações esquecidas) | 🟠 | Modelo com a coluna `integracoes` | `simular_obrigacoes.sql` | plano-importacao-dados §11 |
| A51 | Cadastros duplicados | 🟠 | Higienização; `validar_carga.sql` | V01–V15 | idem |
| A52 | Dado sensível em repositório ou documento | 🔴 | Arquivos só no ambiente do cliente | Revisão antes do commit | idem |

### Fase 6 – Documento eletrônico, TAF e obrigações
| ID | Armadilha | Gravidade | Como evitar | Como perceber | Ver |
|---|---|---|---|---|---|
| A60 | Município ou TSS sem NFS-e com IBS/CBS | 🔴 | Verificar na fase 0 (B08); contingência | Rejeição na NFS-e | configurador-tributos-reforma §6.4 |
| A61 | CBS/IBS não chega ao TAF (`C35`) | 🟠 | Expedição de 12/2025 em diante; TSI ativo | T05 (`C35` × apuração) | taf-como-funciona |
| A62 | **Smart Schedule ligado e quiser voltar ao TSI** | 🔴 | A troca é definitiva: decidir antes | — | idem §9 |
| A63 | Eventos da reforma "solicitados" e nunca enviados | 🔴 | Smart Schedule ativo | Alerta no Monitor de Eventos | idem |
| A64 | Transmissão em produção durante os testes | 🔴 | Ambiente de transmissão = 2 até o aceite | Protocolo de produção inesperado | CLAUDE.md / taf |
| A65 | Período do Reinf fechado sem a retificação | 🟠 | R-2098 para reabrir | Não consegue retificar | taf-como-funciona §9 |
| A66 | Nota de serviço muda de número (RPS → NFS-e) | 🟡 | Conhecer o comportamento | `C20_NUMDOC` × `FT_NFELETR` | idem |
| A67 | Evento da reforma com tipo de autor, valor ou item errado (rejeições 574/575, 1096–1101) | 🟠 | Conferir o papel da empresa na nota (emitente × destinatário) e valores ≤ os do item; o Monitor não filtra a nota pelo evento | Status "Falha de envio"; XML de retorno | manuais/taf-monitor-eventos-reforma §5 |
| A68 | Evento já autorizado e com erro: não há edição | 🔴 | Revisar antes de enviar; corrigir só com o 110001 pelo **mesmo CNPJ e UF** + evento novo | Rejeições 459/460, 1113/1178 no cancelamento | idem §5 e §8 |
| A69 | Uso de evento eliminado (211120) ou de evento do Fisco (412120/412130) | 🟡 | Guia de eventos da NT v1.53 | Evento na lista do Monitor sem previsão na NT | idem §6 |

### Fase 7 – Virada de 01/01/2027
| ID | Armadilha | Gravidade | Como evitar | Como perceber | Ver |
|---|---|---|---|---|---|
| A70 | Título diferente do total da NF | 🔴 | Regra de 2027 com `CJ2_STOTNF = 6` (exceção do RAD no Pagar: 5) | R08 | configurador-tributos-reforma §3 |
| A71 | PIS/COFINS ainda calculados em 2027 (TES) | 🔴 | `MV_DESPICO` com a data de corte | Nota de jan/2027 com PIS/COFINS | §6.5 |
| A72 | PIS/COFINS ainda calculados em 2027 (Configurador) | 🔴 | `F2B_VIGFIM` nas regras de PIS e COFINS | Auditoria C11 | §6.5 |
| A73 | **Fórmulas que usam PIS/COFINS viram zero** (inclusive a base do CBS/IBS) | 🔴 | Revisar toda regra com `VAL:` de PIS/COFINS antes da virada | Auditoria C12 | §6.5 e §4 |
| A74 | Cliente misto (TES + Configurador) desliga só um lado | 🔴 | As duas ações | Nota com PIS/COFINS em parte das operações | §6.5 |
| A75 | Regra de 2027 sem teste | 🔴 | Marco obrigatório R08 antes de dezembro | Checklist de virada | projeto §2 |
| A76 | Contratos de preço fixo sem tratar o tributo "por fora" | 🟠 | Pergunta A08; revisar o GCT | Faturamento com margem errada | questionário |
| A77 | Regra de 2027 gravada e esquecida "Em teste", ou aprovada só na Matriz | 🔴 | Aprovar (com as regras encadeadas) e conferir a Central de Diagnóstico em **cada** filial (T09) | IBS/CBS em PENDENTE; nota de 2027 sem CBS/IBS | configurador-tdn-p12-temas §2.1 e §2.3 |
| A78 | Base da carga automática de 2026 (TB0001, com PIS/COFINS) reaproveitada em 2027 | 🔴 | Base nova de 2027 sem PIS/COFINS (formulas F9) | Base de 2027 igual à de 2026 | configurador-tributos-reforma §4 |
| A79 | Pacote de desligamento de PIS/COFINS não aplicado (fontes `FISXPIS`/`FISXCOFINS` anteriores a 25/11/2026) | 🔴 | Conferir a data dos fontes no RPO do cliente | `MV_DESPICO` sem efeito | configurador-tributos-reforma §6.5 |

### Fase 8 – Transição 2029–2033 e sustentação
| ID | Armadilha | Gravidade | Como evitar | Como perceber | Ver |
|---|---|---|---|---|---|
| A80 | ISS e IBS sem vigência por ano | 🔴 | Uma regra por ano de transição | Alíquota errada no ano | configurador-tributos-reforma §6.4 |
| A81 | Expedição nova muda o comportamento sem ninguém ver | 🟠 | Boletim mensal; reteste da matriz | Divergência na conferência mensal | projeto §3 |
| A82 | Acesso ao FISA170 sem restrição; alteração sem rastro | 🟠 | T01 e T02 (Audit Trail) | Relatório de alterações | configurador-tributos-reforma §6.2 |
| A83 | Conferência mensal pulada | 🟠 | Calendário fixo (seção 4) | T05–T08 sem evidência | idem |

### Fase 9 – Nosso próprio trabalho (processo interno)
| ID | Armadilha | Como evitar |
|---|---|---|
| A90 | Manual marcado como validado sem ter sido executado | Status de validação honesto; validar no laboratório |
| A91 | Conteúdo de terceiros copiado (marca, texto) | Usar só a estrutura e os dados técnicos; citar a fonte |
| A92 | Fonte desatualizada | Data de leitura em toda referência; revisar no boletim |
| A93 | Senha digitada ou gravada pelo Claude | Login sempre pelo Robson; senhas por DPAPI |
| A94 | Alteração no ambiente local sem pedido | Regras do `CLAUDE.md`: confirmar antes de compilar, aplicar patch ou alterar dados |
| A95 | Licença oficial (TotvsId) ligada no ambiente de teste | Não ligar (TPH fica OFF) |

---

## 3. Portões (go/no-go) entre as fases
| Portão | Só avança se |
|---|---|
| **P0 → P1** | Contrato com premissas e "fora do escopo"; aprovador fiscal nomeado; acesso testado |
| **P1 → P2** | Homologação atualizada (artefatos de 07/12 + expedição); Central de Diagnóstico "Atualizado"; rollback pronto |
| **P2 → P3** | Matriz de regras assinada; fato gerador do RAD decidido; base de serviços aprovada |
| **P3 → P4** | Auditoria C01–C12 sem pendência crítica; dependências testadas |
| **P4 → Produção** | R01–R10 com evidência; checklist do manual RAD; controles T01–T08 ligados; aceite do fiscal |
| **Virada 2027** | A70–A75 conferidos; nota de 2026 e nota de 2027 testadas lado a lado |

## 4. Calendário de riscos (próximos marcos)
| Quando | Marco | Armadilhas a vigiar |
|---|---|---|
| **A partir de 07/12/2026** | Artefatos obrigatórios nas patches | A10, A11, A12 |
| **Dez/2026** | Backoffice com o RAD; desligamento de PIS/COFINS na expedição Fiscal | A40–A44, A33 |
| **Até 31/12/2026** | Regras de 2027 testadas; PIS/COFINS com data final; fórmulas revisadas; regras aprovadas e Central de Diagnóstico em OK por filial | A70–A79 |
| **Mensal em 2026** | Eventos da reforma (dispensa de recolhimento) | A05, A63 |
| **Mensal (sempre)** | Conferência T05–T08; auditoria C01–C12; boletim de expedições | A81–A83 |
| **2029 a 2032** | ISS cai e IBS sobe ano a ano | A80 |
| **2033** | Fim de ICMS e ISS | A80, revisão geral |

## 5. Lacunas que ainda temos (para fechar)
1. **Nada foi validado em ambiente** (laboratório parado no login; pacote de dez/2026 ainda não aplicado).
2. **Exemplo numérico de serviço** (base com ISS) ainda não montado com um fiscal.
3. **Valor de `MV_DESPICO`** a confirmar na interface: localmente está gravado `" "` literal.
4. **TSS** não instalado localmente; a NFS-e com IBS/CBS (R10) não é testável hoje.
5. ~~Auditoria do RAD e do desligamento de PIS/COFINS~~ **feito em 03/12/2026**: `auditar_configurador.sql` C09 (vínculo `F2B_RFIN`), C10 (`CJ2_STOTNF` × `FKK`), C11 (`MV_DESPICO` e PIS/COFINS sem data final), C12 (fórmulas com `VAL:`/`BAS:`/`ALQ:` de PIS/COFINS).

## Histórico
| Versão | Data | O que mudou |
|---|---|---|
| 1.0 | 2026-12-03 | Criação a partir dos estudos, do manual do RAD, do comunicado de 07/12 e do TDN de PIS/COFINS |
| 1.1 | 2026-12-03 | A67–A69 e ressalva de serviços na A05, a partir do manual do Monitor de Eventos (TAFA635) |
| 1.2 | 2026-12-22 | A25–A27 e A77–A79 a partir do índice TDN do Configurador (`configurador-tdn-p12-temas.md`); RAD sem participante renumerado de A46 para A48 (o número estava repetido) |
