# FAQs do Faturamento (SIGAFAT) - estudo para implantação em empresa de serviços

Fonte: TDN, FAQs - Faturamento Protheus, lido em 22/12/2026. 316 páginas; 15 delas sem versão publicada (só o aviso de rascunho).

Leitura: as 40 FAQs da seção 3 foram lidas no texto integral ou quase integral (as maiores, por trechos). As demais foram classificadas pelo início e pelo trecho de solução de cada página. Antes de aplicar em cliente, abra a página pelo pageId.

Marca "⚠️ pré-2027": trata de configuração de PIS/COFINS, extintos em 01/01/2027. CSLL e IRRF não mudam por isso.

## 1. Classificação por tema

| Tema | Qtde |
|---|---|
| Pedido de venda | 47 |
| Liberação/crédito | 24 |
| Documento de saída | 25 |
| Exclusão/cancelamento | 11 |
| NF-e/NFS-e/transmissão | 8 |
| Impostos/TES | 11 |
| Financeiro/duplicatas | 21 |
| Comissões | 8 |
| Preço/desconto | 26 |
| Numeração/série | 11 |
| Relatórios | 14 |
| Erros de sistema | 23 |
| Outros | 87 |
| **Total** | **316** |

Contagem por tema principal. Uma FAQ conta uma vez.

## 2. Catálogo completo (316)

Agrupado por tema.

### Pedido de venda (47)

| Tema | Pergunta (resumida) | Solução em 1 linha | pageId |
|---|---|---|---|
| Pedido de venda | Contrato de parcerias (FATA400) | Contrato de entrega futura com preço garantido; gera pedidos. | 789990043 |
| Pedido de venda | Eliminar resíduos (MATA500) | Elimina saldo abaixo do percentual; grava bloqueio R. | 789989760 |
| Pedido de venda | FAT0015 Campos na grade da Venda Assistida | Criar o campo em SLR e SL2 como usado. | 225949955 |
| Pedido de venda | FAT0096 Uso de moeda no Faturamento | Pedido em moeda; documento converte para real na emissão. | 240980147 |
| Pedido de venda | FAT0131 Controle de reservas (MATA430) | Reserva estoque sem liberar o pedido. | 253988927 |
| Pedido de venda | FAT0138 Faturar na 2ª unidade de medida | Cadastrar segunda UM e fator; movimento segue na 1ª. | 265784064 |
| Pedido de venda | FAT0143 Limite de itens no pedido e na nota | Pedido aceita 300 itens; dividir em mais pedidos. | 267791076 |
| Pedido de venda | FAT0172 Orçamento de vendas (MATA415) | Campos e configurações do orçamento. | 271168172 |
| Pedido de venda | FAT0293 Pedido x ordem de produção | Vincular pelo pedido ou gerando OP por venda. | 527855201 |
| Pedido de venda | FAT0305 Pedido via Integrador XML | Colocar XML na pasta INN e rodar pelo Schedule. | 657525433 |
| Pedido de venda | FAT0308 API SalesTaxes | REST devolve valores e tributos do pedido. | 696684804 |
| Pedido de venda | Pedidos de venda (MATA410) | Guia completo: campos, impostos/ISS, parâmetros, gravação. ⚠️ pré-2027 nos trechos de PIS/COFINS. | 789976267 |
| Pedido de venda | FAT0159 ADA_FILENTR no contrato | Filial diferente exige tabelas compartilhadas. | 268591724 |
| Pedido de venda | FAT0179 Bloqueio de preço no contrato | MV_HBLCONT e MV_CPOCONT. | 271181275 |
| Pedido de venda | FAT0043 C5_NOTA/C5_SERIE com XXXXXX | Pedido encerrado por resíduo ou exclusão; normal. | 235336485 |
| Pedido de venda | FAT0227 Eliminar resíduo | MATA500 ou MATA410; desfazer C6_BLQ exige MV_RSDOFAT e MV_ALTPED. | 285655735 |
| Pedido de venda | FAT0260 Resíduo não elimina item com reserva | Log mostra os itens; retirar a reserva. | 374312070 |
| Pedido de venda | A410TIPO9 com indenização | Ajustar soma das parcelas ao total do pedido. | 407112501 |
| Pedido de venda | FAT0199 Forma de pagamento na regra de negócio | Usa E4_FORMA da condição; habilitar o campo. | 272419454 |
| Pedido de venda | FAT0119 Reserva por ExecAuto | Chamar A430Reserv(). | 244936927 |
| Pedido de venda | FAT0249 Help Uniqueline na reserva | Cadastrar nova reserva para o mesmo produto. | 344478276 |
| Pedido de venda | FAT0266 MV_DELRES e MV_DELRES2 | Controlam exclusão da reserva ao excluir/alterar o pedido. | 389546972 |
| Pedido de venda | Aprovação de vendas (MATA416) | Efetiva orçamento em pedido. | 561066579 |
| Pedido de venda | Orçamento bloqueado por regra | Ajustar ou liberar conforme FATA100. | 271182137 |
| Pedido de venda | Orçamento não reabre após excluir pedido | Status B não reverte; é regra de negócio. | 244446388 |
| Pedido de venda | Reservar produto no orçamento | Orçamento não reserva; configurar reserva. | 236596953 |
| Pedido de venda | Sugestão de orçamentos (MATA405) | Monta kits que geram orçamento. | 560647995 |
| Pedido de venda | FAT0165 Pedido em operação triangular | Retorno para CNPJ diferente do remetente. | 269419024 |
| Pedido de venda | FAT0196 Pedido tipo B | Guarda/conserto; não é venda. | 272412354 |
| Pedido de venda | FAT0026 Conteúdos de C6_OP | Códigos de 01 a 08 da situação de OP. | 225950179 |
| Pedido de venda | FAT0066 Opcionais no pedido | Cadastrar opcionais no produto e estrutura. | 236603033 |
| Pedido de venda | FAT0090 Título C5_CLIENTE no tipo D | MV_ENCHOLD define a troca do rótulo. | 240976659 |
| Pedido de venda | FAT0112 Complemento de preço/quantidade | Pedido tipo C apontando a nota de origem. | 244715906 |
| Pedido de venda | FAT0123 Aumentar C6_PEDCLI | Alterar o tamanho conforme orientação do campo/grupo. | 244940463 |
| Pedido de venda | FAT0126 Preenchimento automático de itens | Sem versão publicada. | 249954897 |
| Pedido de venda | FAT0139 Rentabilidade no pedido | Aba da planilha financeira; configurar custo. | 266963014 |
| Pedido de venda | FAT0144 Pedido com valor zero | TES com F4_VLRZERO=S. | 267791120 |
| Pedido de venda | FAT0152 Quantidade mínima de venda | B1_LOTEVEN no produto. | 267798243 |
| Pedido de venda | FAT0153 Venda presencial | Configurar indicador de presença e frete. | 267803090 |
| Pedido de venda | FAT0156 C6_DESCRI difere de B1_DESC | Vem de MATA370 (A7_DESCCLI) ou da grade. | 268578844 |
| Pedido de venda | FAT0205 Ocultar janela de opcionais | PE MTSELEOP em vez de desligar MV_SELEOPC. | 274317383 |
| Pedido de venda | FAT0236 Kit de produtos | Faturamento não tem kit; lançar os componentes. | 317311809 |
| Pedido de venda | FAT0275 C5_USERLGI e C5_USERLGA juntos | Liberação e integrações atualizam o registro na inclusão. | 422543611 |
| Pedido de venda | FAT0277 C6_UM não atualiza | Excluir a linha e incluir de novo. | 425094974 |
| Pedido de venda | FAT0279 Filtro da busca some | Comportamento do browse; usar filtro salvo. | 433239759 |
| Pedido de venda | FAT0294 Tecla F10 código de barras | A410Barra abre a seleção. | 528451799 |
| Pedido de venda | MATA416 não gera pedido sem sugestão | F12 do MATA416: "Gera PV s/Sugestão?" = Sim. | 271181138 |

### Liberação/crédito (24)

| Tema | Pergunta (resumida) | Solução em 1 linha | pageId |
|---|---|---|---|
| Liberação/crédito | Como funcionam análise, bloqueio e liberação do pedido? | Crédito antes do estoque; MV_BLOQUEI liga crédito; MATA440 libera manual ou automático. | 789989803 |
| Liberação/crédito | FAT0198 Consulta Serasa | Descontinuada; indisponível a partir de 12.1.2510. | 272412628 |
| Liberação/crédito | FAT0317 Estorno de liberação no MATA460A | "Marcados" não marca bloqueados; usar "Posicionado". | 814538355 |
| Liberação/crédito | Log de pedido de venda | Registra motivos de bloqueio e liberação. | 899195887 |
| Liberação/crédito | Retirar liberação manual do pedido | Restringir o acesso para forçar análise automática. | 225263701 |
| Liberação/crédito | Códigos de bloqueio na SC9 | C9_BLCRED e C9_BLEST explicam o motivo; não alterar tabela. | 225267046 |
| Liberação/crédito | FAT0009 Análise de estoque | F4_ESTOQUE=S submete o item à avaliação. | 555270781 |
| Liberação/crédito | FAT0024 Análise de crédito | MV_BLOQUEI, MV_CREDCLI, MV_LIMINCR, MV_LIBNODP e A1_LC/A1_RISCO. | 225950030 |
| Liberação/crédito | FAT0242 Liberação e bloqueio do pedido | F12 "Sugere qtde liberada", MATA440; alterar pedido estorna liberação. | 330839110 |
| Liberação/crédito | FAT0287 Bloqueio de regra e verba | FATA100 bloqueia; liberar em FATA210. | 484697931 |
| Liberação/crédito | FAT0151 MV_GRVBLQ2 com endereço | Com MV_GERABLQ=S, bloqueia e depois permite liberar o saldo. | 267796010 |
| Liberação/crédito | MV_AVALCRD ao alterar pedido liberado | .T. não reavalia se o valor não subir; risco continua valendo. | 374309314 |
| Liberação/crédito | FAT0121 Legenda amarela com bloqueio de crédito | MATA410 não mostra crédito/estoque; ver MATA450/455. | 244940135 |
| Liberação/crédito | FAT0174 C5_TIPLIB | Por item libera parcial; por pedido bloqueia tudo. | 271161013 |
| Liberação/crédito | "Nova liberação" no MATA455 | Libera quantidade menor; MV_SELTNEW escolhe lotes. | 274312270 |
| Liberação/crédito | Impedir liberação parcial | Ajustar opções de liberação e restringir acesso. | 225264398 |
| Liberação/crédito | Liberar conforme saldo disponível | F12 e MV_GERABLQ geram linha liberada e bloqueada. | 225267328 |
| Liberação/crédito | Bloqueio/liberação "indevida" de estoque | Checklist de parâmetros, TES e saldos (B2). | 239036876 |
| Liberação/crédito | MV_ESTNEG não impede negativo na liberação manual | Sem efeito no Faturamento; para não negativar, usar só liberação automática. | 225950880 |
| Liberação/crédito | MV_SLDRESE=N ainda considera reserva | Sem efeito no Faturamento: o pedido sempre desconta as próprias reservas. | 807997262 |
| Liberação/crédito | Reservar estoque só no faturamento | Liberar só crédito, sem reservar estoque. | 235575382 |
| Liberação/crédito | MATA450 x MATA450A | Uma analisa por pedido; outra por cliente. | 285662071 |
| Liberação/crédito | Crédito considerando todas as filiais | Compartilhar SA1, SE1 e SE5 ou customizar a query. | 280733140 |
| Liberação/crédito | Bloqueio/liberação "indevida" de crédito | Checklist: MV_BLOQUEI, MV_RISCOx, E1_STATUS, A1_SALDUP/SALPEDL. | 239036879 |

### Documento de saída (25)

| Tema | Pergunta (resumida) | Solução em 1 linha | pageId |
|---|---|---|---|
| Documento de saída | Documentos de saída e faturamento (guia geral) | Gerar nota do pedido liberado (MATA461); perguntas e parâmetros de geração. ⚠️ pré-2027 na parte de PIS/COFINS. | 789976570 |
| Documento de saída | FAT0007 Devolução de compra | Emitir pedido tipo D referenciando a nota de origem. | 225264003 |
| Documento de saída | FAT0020 M460MARK perdeu o filtro da SC9 | Não usar SET FILTER; montar query própria no ponto de entrada. | 225266956 |
| Documento de saída | FAT0067 Reajuste de preço (MATA511B) | Gera notas de complemento de preço em lote. | 237371511 |
| Documento de saída | FAT0071 Informação complementar na nota | C5_MENNOTA leva a F2_MENNOTA; aumentar tamanho pelo dicionário. | 238028227 |
| Documento de saída | FAT0082 Rateio de frete, seguro e despesa | MV_RATDESP define rateio por valor ou peso. | 239024024 |
| Documento de saída | FAT0200 Impedir nota com data retroativa | Tirar acesso 51 (MATA460A); MATA410 exige privilégio ou M460MKB. | 272705839 |
| Documento de saída | FAT0232 Peso bruto e líquido | Peso vem dos itens ou de C5; customizar por PE01NFESEFAZ. | 286023511 |
| Documento de saída | FAT0285 Poder de/em terceiros | Guia de remessa e retorno com saldo em terceiros. | 446701767 |
| Documento de saída | FAT00296 Lote, série e endereço | MV_RASTRO, MV_LOCALIZ e parâmetros de rastreabilidade. | 544183054 |
| Documento de saída | FAT0316 Estoque tardio na nota (MV_NFS_JOB) | Atualiza SB2 por job; reduz lock. | 58098378 |
| Documento de saída | FAT0008 Aglutinar pedidos e itens | Lote e datas de entrega distintas quebram linhas ou notas. | 225264286 |
| Documento de saída | FAT0079 Relacionar CT-e à nota de saída | Sem rotina padrão no Faturamento; usar alternativa/customização. | 239010821 |
| Documento de saída | FAT0117 Centro de custo na nota | Vem do item do pedido (gatilho do produto) para a SD2. | 244936415 |
| Documento de saída | FAT0171 Faturamento mínimo | Pergunta "Vl. mínimo p/ faturar" no MATA460A. | 270106491 |
| Documento de saída | FAT0245 Ordem dos itens na nota | MATA460A - Outras Ações - Ordem, antes de gerar. | 338374819 |
| Documento de saída | FAT0157 Complemento de devolução de compra | Emitir complemento ou refazer com despesas acessórias. | 268585909 |
| Documento de saída | FAT0246 Devolução após mudança de CNPJ | Alterar o CNPJ ou cadastrar nova entidade; validar com o fiscal. | 341222313 |
| Documento de saída | FAT0188 F2_MENNOTA fixo em 60 | Aplicar o dicionário corretivo da release. | 271677026 |
| Documento de saída | FAT0118 C5_FRETE e C5_TPFRETE | Frete só informativo vai em C5_MENNOTA. | 244936484 |
| Documento de saída | FAT0010 Peso, volume e espécie | Preencher F2_PLIQUI, F2_PBRUTO, F2_VOLUME1, F2_ESPECI1. | 225264487 |
| Documento de saída | FAT0057 Retorno com poder de terceiros | Retornar pela nota de origem (F4 do saldo). | 236431772 |
| Documento de saída | FAT0080 Operação triangular (conceito) | Três empresas em remessa e venda. | 238038517 |
| Documento de saída | FAT0098 Beneficiamento com terceiros | Pedido tipo B com fornecedor e TES de poder 3. | 240980472 |
| Documento de saída | FAT0011 Relacionar remessa e venda | Informar nota, série e item de origem. | 225264561 |

### Exclusão/cancelamento (11)

| Tema | Pergunta (resumida) | Solução em 1 linha | pageId |
|---|---|---|---|
| Exclusão/cancelamento | Excluir documento de saída (MATA521A) | Exclui títulos, devolve estoque e reabre o pedido; pode rodar por job. | 789989868 |
| Exclusão/cancelamento | FAT0141 "Verifique documentos relacionados" | Há nota de complemento (D2_NFORI); excluir ela primeiro. | 266979207 |
| Exclusão/cancelamento | FAT0319 Exclusão "apto a faturar" com série | Informar C6_NUMSERI para preservar o número de série. | 844964963 |
| Exclusão/cancelamento | FAT0150 Excluir NFS fora do prazo | MV_EXCNFS, MV_TIPOPRZ, MV_VLDSBT; processo administrativo ou substituta. | 267797581 |
| Exclusão/cancelamento | FAT0191 Job FATJOBNFE de cancelamento | MV_CANCNFE/MV_CANNFSE=.T.; exclui só após autorização. | 272154294 |
| Exclusão/cancelamento | FAT0216 "Título parcialmente baixado" já estornado | E5_LA em branco no estorno; contabilizar; ver PE F040DELC. | 279170852 |
| Exclusão/cancelamento | FAT0258 Restaurar nota excluída e autorizada | Refaturar com o mesmo número e monitorar no NFESEFAZ. | 364928856 |
| Exclusão/cancelamento | FAT0265 Help BAIXAPARC | Cancelar a baixa; checar SE5, SE2, borderô e tarifas. | 384589477 |
| Exclusão/cancelamento | FAT0267 Nota de outro módulo não exclui | Ver D2_ORIGLAN; excluir na rotina de origem. | 392502936 |
| Exclusão/cancelamento | FAT0302 Perguntas da exclusão (F12) | Controlam contabilização on-line e exibição dos lançamentos. | 571010769 |
| Exclusão/cancelamento | FAT0282 Endereço na exclusão da nota | MV_PDEVLOC define voltar ou redistribuir. | 438282256 |

### NF-e/NFS-e/transmissão (8)

| Tema | Pergunta (resumida) | Solução em 1 linha | pageId |
|---|---|---|---|
| NF-e/NFS-e/transmissão | FAT0106 Tipos de título mostrados na DANFE | MV_LJTPNFE define os tipos e vencimentos. | 244424303 |
| NF-e/NFS-e/transmissão | FAT0122 Bloquear caracteres especiais (MV_ACENTO) | Configurar MV_ACENTO para evitar erro de transmissão. | 244940315 |
| NF-e/NFS-e/transmissão | FAT0158 Protheus série 3 | Sem versão publicada. | 268587410 |
| NF-e/NFS-e/transmissão | FAT0262 NF-e 4.0 no Faturamento | Atualizar dicionário e fontes; revisar frete e tags de duplicata. | 379309314 |
| NF-e/NFS-e/transmissão | FAT0323 Eventos IBS/CBS no TAF | Monitor TAFA635; evento 112150 atualiza previsão de entrega. | 1101859672 |
| NF-e/NFS-e/transmissão | FAT0185 Contabilizar número da NFS-e | Não há LP próprio; contabilizar off-line com F2_NFELETR. | 271676309 |
| NF-e/NFS-e/transmissão | FAT0023 NF modelos 21 e 22 | Regras de comunicação e energia; série e TES próprios. | 225950019 |
| NF-e/NFS-e/transmissão | FAT0147 F2_HORA errada, rejeição 703/578 | MV_HORARMT, MV_HVERAOI/OF; refazer a nota. | 267794836 |

### Impostos/TES (11)

| Tema | Pergunta (resumida) | Solução em 1 linha | pageId |
|---|---|---|---|
| Impostos/TES | FAT0013 Lei da Transparência 12.741 | Seguir o documento do chamado TPUU54. | 225268231 |
| Impostos/TES | FAT0237 MV_FOLMES (desoneração) não funciona na P12 | Parâmetro desabilitado; informar a competência na própria rotina. | 317319494 |
| Impostos/TES | Impostos no Faturamento | Configurar impostos; conferir na planilha financeira. | 791189452 |
| Impostos/TES | FAT0113 Venda Direta interestadual | Atualizar versão: antigas tratavam como venda interna. | 244919824 |
| Impostos/TES | Contabilizar impostos na nota | LP 610/620 usam SD2/SF2; fiscal no on-line via MaFisRet. | 821172627 |
| Impostos/TES | FAT0187 Contabilizar ICMS EC 87 | Buscar os valores de partilha da nota na LP. | 271676899 |
| Impostos/TES | FAT0078 IPI na desoneração da folha | Ver receita bruta x base na tabela S033. | 238038621 |
| Impostos/TES | FAT0116 Desoneração da folha (S033) | Conferir configurações e valores da S033. | 244936287 |
| Impostos/TES | FAT0076 TES para poder de terceiros | Remessa com F4_PODER3=R; retorno com D. | 238037881 |
| Impostos/TES | FAT0177 Tratamento tributário diferenciado | Regime especial estadual; configurar conforme a concessão. | 271168539 |
| Impostos/TES | FAT0195 Nota maior que o pedido | Impostos calculam na nota; conferir planilha financeira e TES. | 272412132 |

### Financeiro/duplicatas (21)

| Tema | Pergunta (resumida) | Solução em 1 linha | pageId |
|---|---|---|---|
| Financeiro/duplicatas | FAT0087 Frete de item sem duplicata sai do título | Comportamento do rateio; conferir TES e parâmetros de despesa. | 240292821 |
| Financeiro/duplicatas | FAT0089 Condições de pagamento (MATA360) | Tipos, parcelas, MV_DIACONT, MV_NUMPARC e pontos de entrada. ⚠️ pré-2027 na retenção PIS/COFINS. | 240310845 |
| Financeiro/duplicatas | FAT0105 Forma de pagamento não integra ao financeiro | MATA410 não trata cheque/cartão; só Venda Direta e Loja. | 243648380 |
| Financeiro/duplicatas | FAT0149 Adiantamento (RA) no pedido | Condição com E4_CTRADT; vincular em Outras Ações - Adiantamento. | 267796506 |
| Financeiro/duplicatas | FAT0214 Frete na mesma moeda do título | MV_MOEDTIT e MV_FRETMOED=S. | 274848602 |
| Financeiro/duplicatas | Geração de títulos ao faturar | F4_DUPLIC=S, pedido liberado, C5_CONDPAG, tipo diferente de B/D. | 790653376 |
| Financeiro/duplicatas | ⚠️ pré-2027 Retenção PIS/COFINS/CSLL na 1ª parcela (entrada) | MV_RATPIS, MV_RATCOF, MV_RATCSLL=.F. (CSLL continua válida). | 235336616 |
| Financeiro/duplicatas | Condição de pagamento tipo 3 | Informar o número de parcelas na 1ª posição. | 435107666 |
| Financeiro/duplicatas | Condição de pagamento tipo 9 | Parcelas e datas digitadas no pedido. | 238034990 |
| Financeiro/duplicatas | Campos da grid da condição de pagamento | Sem versão publicada. | 284355574 |
| Financeiro/duplicatas | FAT0211 Vencimento da duplicata no XML | Vem do vencimento do título (SE1) para cobr/dup. | 274843437 |
| Financeiro/duplicatas | Limite mínimo/máximo na condição | Trocar a condição ou ajustar o valor; não considera impostos. | 268578622 |
| Financeiro/duplicatas | Tipo 9 fora do Faturamento | Condição exclusiva do Faturamento. | 239037434 |
| Financeiro/duplicatas | FAT0215 MV_MOEDTIT | S gera o título na moeda do pedido. | 274848989 |
| Financeiro/duplicatas | FAT0097 Juros no Faturamento | MV_TXPER alimenta E1_PORCJUR e E1_VALJUR. | 240980367 |
| Financeiro/duplicatas | FAT0115 Transferir títulos entre filiais ao faturar | Ativar a transferência automática do financeiro. | 244936315 |
| Financeiro/duplicatas | FAT0129 Gerar NCC | Devolução com TES que gera duplicata; MV_CMPDEVV compensa. | 253988395 |
| Financeiro/duplicatas | FAT0130 Gerar NDF | Devolução de compra com TES que gera duplicata; compensar. | 253988539 |
| Financeiro/duplicatas | FTJOBPVCF fluxo de caixa do pedido | Job atualiza o financeiro ao incluir pedido com duplicata. | 239035653 |
| Financeiro/duplicatas | FAT0038 Helps de natureza A410NAT* | MV_1DUPNAT/MV_2DUPNAT e natureza ativa. | 233761415 |
| Financeiro/duplicatas | FAT0154 Saldo de despesas na planilha | Planilha não calcula saldo de frete/seguro/despesa. | 268572783 |

### Comissões (8)

| Tema | Pergunta (resumida) | Solução em 1 linha | pageId |
|---|---|---|---|
| Comissões | Vendedores e comissões (MATA040) | Cadastro base para cálculo de comissão. | 789989635 |
| Comissões | FAT0052 Configurar comissões | MV_TPCOMIS, A3_ALEMISS/A3_ALBAIXA, FINA440; PIS/COFINS ⚠️ pré-2027 (A3_PISCOF). | 235598457 |
| Comissões | FAT0036 Hierarquia do % de comissão | C6_COMIS1, B1_COMIS, C5_COMIS1, A1_COMIS, A3_COMIS. | 232818579 |
| Comissões | FAT0044 Mais de 5 vendedores | Criar os campos adicionais de vendedor e comissão. | 235336544 |
| Comissões | FAT0109 Comissão pelo cliente | Preencher A1_VEND e A1_COMIS juntos. | 244433595 |
| Comissões | FAT0120 Comissão na folha | A3_NUMRA e verbas; grava na SRK. | 244939939 |
| Comissões | FAT0127 "Gera comissão zerada" sem efeito | Pergunta descontinuada no MATR540. | 253986712 |
| Comissões | FAT0230 Pagamento de comissões (MATA530) | A3_GERASE2: título a pagar (COM), folha ou só data. | 286010234 |

### Preço/desconto (26)

| Tema | Pergunta (resumida) | Solução em 1 linha | pageId |
|---|---|---|---|
| Preço/desconto | FAT0017 Percentual de acréscimo no pedido | E4_ACRSFIN na condição; leva a C5_ACRSFIN. | 225267190 |
| Preço/desconto | FAT0032 MV_NDESCTP | .T. não grava diferença de tabela como desconto na nota. | 225950739 |
| Preço/desconto | FAT0035 Descontos, acréscimos e arredondamento | Desconto incide no preço de lista; financeiro (C5_DESCFI) só na baixa. | 225266984 |
| Preço/desconto | FAT0092 Regras de bonificação (FATA090) | Cadastra bônus por produto/quantidade. | 240979456 |
| Preço/desconto | FAT0093 Regras de desconto (FATA080) | Desconto automático por cliente, produto, condição, faixa; mesma moeda. | 240979573 |
| Preço/desconto | FAT0225 Publicação de preço | MV_LJCNVDA=.T. para alterar tabela ao efetivar. | 284468528 |
| Preço/desconto | FAT0269 Precificação | Rotinas de preço: tabela, regras, B1_PRV1, gatilhos. | 393364250 |
| Preço/desconto | Tabelas de preço (OMSA010) | Cadastro por produto, faixa e região. | 789989563 |
| Preço/desconto | FAT0207 Desconto recalcula valor/percentual | Ajustar casas decimais pelos grupos de campos. | 274322792 |
| Preço/desconto | FAT0288 Mais de uma TES na bonificação | Não; usa MV_BONUSTS; senão pedido manual. | 515283039 |
| Preço/desconto | FAT0180 MV_REGDPRI | Define o índice de busca da regra de desconto. | 271181341 |
| Preço/desconto | Regras de bloqueio por margem (FATA101) | Só vale para orçamentos do SIGALOJA. | 561628537 |
| Preço/desconto | FAT0004 Atualizar preços em pedidos existentes | MV_PVRECAL=.F. (pedido) e MV_ORRECAL=.F. (orçamento); redigitar a tabela; MV_ALTPREC vazio não recalcula. | 224453270 |
| Preço/desconto | FAT0045 Tabela de preço com grade | MV_GRDMULT=MATA410 (multicampo). | 235336581 |
| Preço/desconto | FAT0088 Descrição some na tabela de preço | Ajustar o campo no dicionário (SB1/DA1). | 240302745 |
| Preço/desconto | FAT0148 "Painel de gestão habilitado" | Alterar pela publicação de preços ou desabilitar o painel. | 267795887 |
| Preço/desconto | FAT0160 DA1_PRCMAX não trava | Campo só usado na MATA926. | 268812347 |
| Preço/desconto | FAT0166 Memo de usuário na DA1 | Carregar com PE OM010QRY. | 269421266 |
| Preço/desconto | FAT0175 DA1_TPOPER | Segue regra fiscal com MV_NORTE. | 271168079 |
| Preço/desconto | FAT0181 Reajuste por planilha de custos | Usar MATC010 na OMSA010. | 271181899 |
| Preço/desconto | FAT0251 Pergunta "Gravação da tabela por" | Descontinuada; remover manualmente. | 351019411 |
| Preço/desconto | FAT0270 Gatilho do grupo na tabela | DA1_GRUPO seq. 002: SBM->BM_DESC. | 394215078 |
| Preço/desconto | FAT0278 MV_PVRECAL | .F. recalcula preço ao trocar tabela; .T. mantém. | 433236058 |
| Preço/desconto | FAT0310 Preço não atualiza no pedido aberto | Preço fica em memória; muda com a quantidade; vale a vigência. | 726508630 |
| Preço/desconto | Reajuste da tabela de preço | Opção aplica fator sobre tabela, base e pedidos. | 235598896 |
| Preço/desconto | FAT0059 Cálculo da verba de venda | Desconto acima da regra abate ACL_SALDO. | 236433683 |

### Numeração/série (11)

| Tema | Pergunta (resumida) | Solução em 1 linha | pageId |
|---|---|---|---|
| Numeração/série | FAT0012 Criar série de NF | SX5 tabela 01 (MV_TPNRNFS) e espécie em MV_ESPECIE. | 225267033 |
| Numeração/série | FAT0046 Ajustar numeração automática de tabelas | Ajustar o controle de numeração (License Server/SXE-SXF) acima do maior registro. | 235570751 |
| Numeração/série | FAT0291 Limite de combinações de numeração | Tamanho do campo define o limite; avaliar aumento. | 517124699 |
| Numeração/série | FAT0313 Ajustar numerações do Faturamento | Corrigir controle de numeração e X3_RELACAO (GetSXENum). | 766948884 |
| Numeração/série | FAT0318 Soma1() na numeração | Explica incremento alfanumérico de itens. | 818461721 |
| Numeração/série | FAT0049 Numeração do documento de saída | Seguir MV_TPNRNFS (1=SX5, 2=License, 3=SD9). | 329024579 |
| Numeração/série | FAT0002 Help A460FLOCK | SX5 01 exclusiva ou CHGX5FIL; MV_NUMITEN, MV_ESPECIE; SD9. | 224452632 |
| Numeração/série | FAT0284 Help A461NUMNF | Ajustar SD9 (MATA470) e índices. | 439353768 |
| Numeração/série | FAT0005 Reutilizar número de nota | Excluir no MATA521 e digitar o número; SD9 exige MV_MUDANUM=.T. | 225263579 |
| Numeração/série | FAT0070 Bloquear alteração do número | Retirar o acesso 50 do usuário. | 237398596 |
| Numeração/série | FAT0128 Numeração com 9 dígitos | Alterar grupo de campos, SX5 01 e numeração SF2. | 253987380 |

### Relatórios (14)

| Tema | Pergunta (resumida) | Solução em 1 linha | pageId |
|---|---|---|---|
| Relatórios | FAT0272 Relatórios do Faturamento | Catálogo de relatórios; não mostram cupom do SIGALOJA. | 402068451 |
| Relatórios | Imprimir orçamento (ORCFAT) | Compilar o RDMAKE e usar Outras Ações - Imprimir. | 224452099 |
| Relatórios | Consultas de vendas | Consulta genérica, posição do cliente, nota e rentabilidade. | 560648278 |
| Relatórios | FAT0027 Curva ABC (MATR765/755) | Exige TES com estoque e CFOP em MV_CFOFAT. | 225950327 |
| Relatórios | FAT0056 MATR590 com campos SF2 | Sem versão publicada. | 236430768 |
| Relatórios | FAT0108 MATR590 personalizado | Sem versão publicada. | 244429965 |
| Relatórios | FAT0110 MATR740 dá NOWINDOWS | Descontinuado; usar MATR550. | 244434535 |
| Relatórios | FAT0114 Produto x cliente na lista de preços | MATA370 alimenta o MATR785. | 244928468 |
| Relatórios | FAT0137 Perguntas do MATR550 | Explica preenchimento; não há layout De/Até. | 259558101 |
| Relatórios | ⚠️ pré-2027 FAT0189 MATR590 não deduz PIS/COFINS | F4_AGRPIS e F4_AGRCOF=S; F4_PSCFST vazio/N. | 271874886 |
| Relatórios | FAT0222 Perguntas Range saem em branco | Hífen no código é lido como intervalo; usar De/Até. | 283403165 |
| Relatórios | FAT0226 Descrição some no relatório | Ajustar a pergunta de origem da descrição. | 285649743 |
| Relatórios | FAT0248 Devolução no MATR780 | Informar data da nota de origem e ativar devolução. | 342313935 |
| Relatórios | FAT0263 Metas x realizado | Explica o conteúdo de cada coluna. | 384574156 |

### Erros de sistema (23)

| Tema | Pergunta (resumida) | Solução em 1 linha | pageId |
|---|---|---|---|
| Erros de sistema | FAT0068 Aumento de casas decimais | Usar grupos de campos; revisar todos os campos relacionados. | 237371831 |
| Erros de sistema | FAT0100 Gerar LogProfiler | LogProfiler=1 e Consolelog=1 no ambiente do appserver.ini. | 243638663 |
| Erros de sistema | FAT0164 Help MV_DOCSEQ | Gravar o maior D1/D2/D3_NUMSEQ no parâmetro. | 269090260 |
| Erros de sistema | FAT0240 "EOF em MSRLOCK" | Há registro ausente (quebra de integridade); achar pelo msrlock.eof. | 235575485 |
| Erros de sistema | FAT0241 Registro bloqueado por outro usuário | Ver locks no DBAccess Monitor; MV_FATTRAV=4; revisar PEs e jobs. | 329024248 |
| Erros de sistema | FAT0243 Help REGBLOQ | Cadastro está bloqueado (XX_MSBLQL); desbloquear. | 335348440 |
| Erros de sistema | Tratamento de erros do Faturamento | Sem versão publicada. | 640883694 |
| Erros de sistema | FAT0193 Help A261NONNR | Cadastrar armazém na NNR (MV_CONTERC/MV_ALMTERC). | 272166662 |
| Erros de sistema | FAT0303 Locks na preparação do documento | Lock por registro dentro da transação; ver parâmetros e PEs. | 630367439 |
| Erros de sistema | FAT0033 Help TMKTIP905 | Alinhar campos de parcela com MV_NUMPARC. | 225950783 |
| Erros de sistema | FAT0028 "Não existe taxa para a moeda" | Igualar casas decimais de C6_PRCVEN, D2_PRCVEN e D1_VUNIT. | 225950405 |
| Erros de sistema | [INTERNO] Análise do EOF em MSRLOCK | Roteiro de rastreio do registro ausente. | 516220090 |
| Erros de sistema | FAT0133 Lentidão na 2ª linha do pedido | Sem versão publicada. | 253988858 |
| Erros de sistema | FAT0041 Botão Retorno sem ação / F4NAONOTA | Já há pedido ligado à nota de origem; excluir o resíduo de base. | 234456010 |
| Erros de sistema | FAT0054 HELP OBRIGAT na mensagem única | Rodar o conversor no RM para criar o de/para. | 236422208 |
| Erros de sistema | FAT0145 Chave duplicada na SE1 | Alinhar compartilhamento ou MV_1DUPREF por filial. | 267791330 |
| Erros de sistema | FAT0176 Help OMSA010PRD1 | Informar o produto no F12 ou mudar a visão. | 271168224 |
| Erros de sistema | FAT0183 Data width error em B2 | Acertar saldo negativo ou tirar F4_ESTOQUE indevido. | 271655678 |
| Erros de sistema | FAT0202 A100USARF4 com Logix | Conciliar saldo Logix x SB6. | 280734734 |
| Erros de sistema | FAT0256 A100USARF4 | Quantidade maior que o saldo de terceiros; conferir com F4. | 361447201 |
| Erros de sistema | FAT0297 Filtro relacional não aplica | Cadastrar relação na SX9 e no menu (AO4). | 552080564 |
| Erros de sistema | Help A410LIBER ao excluir pedido | Estornar a liberação (C6_QTDEMP zerado). | 271676512 |
| Erros de sistema | FAT0273 Validação impeditiva do GFE | MV_INTGFE=.F. e MV_INTGFE2=1. | 403746645 |

### Outros (87)

| Tema | Pergunta (resumida) | Solução em 1 linha | pageId |
|---|---|---|---|
| Outros | Página raiz das FAQs | Índice; sem texto próprio. | 646690582 |
| Outros | [INTERNO] Acompanhamento de log de erros | Sem versão publicada (sem conteúdo). | 781196626 |
| Outros | Cadastro de clientes (MATA030/CRMA980) | Guia de tipos, campos e uso do cadastro. | 789989987 |
| Outros | Configurar o Portal do Vendedor | Ativar WebServices/HTTP e cadastrar usuário do portal. | 236596491 |
| Outros | FAT0021 ECF no Faturamento | Faturamento não emite cupom; usar SIGALOJA. | 225268411 |
| Outros | FAT0030 Área de trabalho do vendedor (FATA320) | Configurar a hierarquia de vendedores. | 225950603 |
| Outros | FAT0037 Integração Exchange com área de trabalho | Configurar sincronismo de tarefas e compromissos (FATA320). | 234610307 |
| Outros | FAT0065 Visita ao cliente na área de trabalho | Preencher vendedor e campos de visita do cliente. | 236603592 |
| Outros | FAT0075 Cliente estrangeiro e nota de exportação | A1_EST=EX, A1_TIPO=X, CEP zerado, A1_PAIS estrangeiro. | 238035916 |
| Outros | FAT0099 Bloqueio de cadastros (MSBLQL) | Criar/usar o campo XX_MSBLQL. | 243631527 |
| Outros | FAT0101 Integração com SIGAPCO | MV_PCOINTE=1 e cadastrar contas e pontos de lançamento. | 243647601 |
| Outros | FAT0124 Lançamentos padrão do Faturamento | LP 610/620 (nota), 630/635 (exclusão), 612/621 (pedido). | 244940386 |
| Outros | FAT0163 Associar contatos a entidades | TMKA070 e tabela AC8. | 269088753 |
| Outros | FAT0194 MV_APRVDEV | Só para remito em países localizados. | 272411988 |
| Outros | FAT0206 Bloquear alteração de perguntas | SIGACFG: Usuário > Senhas > Configuração de Perguntas; fixa a resposta por usuário ou grupo. | 274322070 |
| Outros | FAT0220 Pedido por EDI NeoGrid | Pastas, MV_TCNEW e MV_CROSFAT; exige licença TOTVS Colaboração. | 283401659 |
| Outros | FAT0235 Integração Neoway | Atualizar os fontes CRM listados. | 315905091 |
| Outros | FAT0244 Integração Faturamento x GFE | Visão do fluxo com o frete embarcador. | 563413443 |
| Outros | FAT0276 Exportar/importar layout MILE | Usar CFGA600. | 423932458 |
| Outros | FAT0286 Consulta padrão do AGA_MUN | Retirar a consulta CC2AGA do campo. | 447090229 |
| Outros | FAT0289 Filtro por usuário | Criar o filtro no SIGACFG e liberar ao usuário. | 516206256 |
| Outros | FAT00295 MILE no Faturamento | Configurar layouts de importação. | 539702526 |
| Outros | FAT0298 Produto inteligente | Cadastrar família e características (MATA093/098). | 553324598 |
| Outros | FAT0300 Limpeza mensal | Apaga pedidos e notas atendidos; não recomendado. | 554637846 |
| Outros | FAT0301 Oportunidade de venda | Sem versão publicada. | 554655405 |
| Outros | FAT0306 E-mail com Gmail | Ajustar a configuração de envio (senha de app). | 687162208 |
| Outros | FAT0311 Metas de vendas (FATA050) | Comparar meta x realizado por região/vendedor. | 753647768 |
| Outros | FAT0312 Implantar Portal Gestão de Vendas | Checar configurações do ambiente (T-Cloud ou local). | 758503698 |
| Outros | FAT0315 Importar regras de negócio via MILE | Layout especial para FATA100. | 789976984 |
| Outros | FAT0320 Permissões e privilégios | Shift+F6 para achar objeto; bloquear por privilégio. | 845760180 |
| Outros | FAT0321 APIs do Faturamento | Lista de APIs REST/WS e exemplos. | 894394585 |
| Outros | FAT0322 Auditoria de campos | Usar FWLeUserLg ou auditoria do Protheus. | 1052746327 |
| Outros | GPR0001 Preview de pesquisa (SIGAGPR) | Ajustar configuração da pesquisa. | 285655314 |
| Outros | Importar oportunidades via MILE | Adapter tipo MVC. | 850705312 |
| Outros | Integrações EAI de entrada | XML/JSON por mensagem única; configurar adapters. | 709401600 |
| Outros | Ordenação e otimização de telas | Recurso do SIGACFG (2310+) para campos liberados. | 830960417 |
| Outros | PPCL0000 Portal do Cliente | Descontinuado em 31/10/2024; usar o Novo Portal. | 562966921 |
| Outros | [INTERNO] Análise de performance | Sem versão publicada. | 832665971 |
| Outros | CRMA980 com papel de trabalho | Informar a rotina CRMA980BRA. | 1019346452 |
| Outros | Facilitador no cadastro de clientes | Altera vários campos sem abrir o cadastro. | 625949058 |
| Outros | FAT0134 Campos calculados de vendas no cliente | Explica A1_SALDUP, A1_SALPEDL, A1_ATR etc. | 253989073 |
| Outros | FAT0136 Validação do A1_VACUM | Sem versão publicada. | 259555622 |
| Outros | FAT0203 A1_TPFRET difere de C5_TPFRET | Igualar opções e validações dos campos. | 274312248 |
| Outros | FAT0213 Cliente associado não exclui | Limpar A1_GRPVEN antes. | 274844055 |
| Outros | FAT0234 WebService de clientes MVC | Usar o serviço nativo do MATA030. | 301178247 |
| Outros | FAT0271 Campo com nome do cliente | Criar o campo com Posicione no inicializador (e no inicializador do browse). | 397379352 |
| Outros | FAT0307 Compartilhamento ligado a clientes | Tabelas relacionadas devem ter o mesmo modo. | 696092546 |
| Outros | FAT0309 PE MVC na cópia de cliente | MODELVLDACTIVE limpa campos na cópia. | 696685274 |
| Outros | FAT0313 Forçar gravação da AI0 | PE MVC do cadastro de clientes. | 773501430 |
| Outros | Portal do Vendedor | Configurar WebServices e rotinas do portal. | 561847930 |
| Outros | FAT0102 Estorno de lançamento PCO | Configurar estorno no ponto de lançamento. | 243648871 |
| Outros | FAT0132 CTBANFS não roda no Schedule | Desligar multithread para rodar agendado. | 253988824 |
| Outros | FAT0161 Performance do CTBANFS | MV_CNFSTHR (até 30, incompatível com Schedule) e MV_OPTNFS. | 268825968 |
| Outros | FAT0229 CT5_CODCLI não funciona | Só Portugal; usar atividades complementares. | 285663349 |
| Outros | FAT0254 Lançamento duplicado via Schedule | Agendar só uma filial; o range vem das perguntas. | 356815352 |
| Outros | FAT0283 "Contabilização não pode ser executada" | Multithread exige MV_ALTLCTO=N e MV_PRELAN=D. | 438288185 |
| Outros | Integração Faturamento x Contabilidade | Cadastrar calendário, moeda, plano e LPs; MV_CTBNFSE=2 resolve erro de semáforo. | 567765339 |
| Outros | FAT0190 De/para NeoGrid | Revisar tags vazias e de/para do XML. | 272140944 |
| Outros | FAT0221 Validar pedido do Colaboração 2.0 | Ver logs XML e CKO_FLAG. | 283401717 |
| Outros | FAT0055 Cliente não vai ao emitente GFE | Revisar parâmetros de integração no GFE. | 236424074 |
| Outros | FAT0072 GW8_TRIBP/GRDICM como Sim | Campos próprios do GFE; não refletem a nota. | 238030322 |
| Outros | FAT0167 Redespacho pago ou não | Só por PE OMSM0111/GFEXFB08. | 269429283 |
| Outros | FAT0173 Múltiplos redespachos | Criar os campos F2_ para redespacho. | 270921903 |
| Outros | FAT0223 Erro GW1_EMISDC | Revisar instalação da integração GFE e OMSM011. | 284330253 |
| Outros | FAT0244 Ocorrências com GFE | Lista de erros e correções da integração. | 337359685 |
| Outros | FAT0261 Simulação de frete | Sem versão publicada. | 374313356 |
| Outros | [INTERNO] Faturamento com GFE | Sem versão publicada. | 563437445 |
| Outros | Modelos de layout MILE (interna) | Repositório de exemplos. | 574389620 |
| Outros | Consignação industrial - livros (MP11) | Sem versão publicada. | 729236854 |
| Outros | FAT0003 Converter prospect em cliente | Automática ao ganhar a oportunidade com AD1_PROSPE ou orçamento com CJ_PROSPE; PE TMK273PTC. | 224453124 |
| Outros | FAT0062 Oportunidade com proposta | Usar FATA300 e proposta comercial. | 236597598 |
| Outros | FAT0077 Categoria na oportunidade | MV_VALGRP=.F. | 238038561 |
| Outros | FAT0081 Imprimir proposta no Word | MV_PATWORD e modelos DOT. | 239035266 |
| Outros | Oportunidade ligada a orçamento | Incluir FATA300 e vincular ao MATA415. | 236598760 |
| Outros | FAT0107 RM TOP x C6_PROJPMS | PMSXSOLUM exige integridade com AF8. | 244426112 |
| Outros | FAT0142 Logix x A1_DDI | Cadastrar país na ACJ e ajustar carga. | 267785286 |
| Outros | FAT0304 Clientes x Vtex (EAI) | Vtex grava cliente no MATA030 via mensagem. | 648436197 |
| Outros | Integração EAI de saída | Cadastrar rotas no APCFG021. | 795924838 |
| Outros | PPCL0001 Configurar Portal do Cliente | Mesmas premissas do portal do vendedor. | 514744381 |
| Outros | PPVD0004 Orçamento no portal | Passo a passo de inclusão. | 553353111 |
| Outros | PPVD0005 Pedido no portal | Passo a passo de inclusão. | 553908796 |
| Outros | FAT0292 Eventos M-Messenger descontinuados | Lista dos eventos retirados. | 521119482 |
| Outros | FAT0069 Vendedores verem contatos | Liberar "Contato" na equipe (FATA060). | 237373115 |
| Outros | FAT0162 Banco de conhecimento do vendedor | Outras Ações - Anotações/Anexar. | 268826983 |
| Outros | Página interna | Sem versão publicada. | 272154667 |
| Outros | FAT0103 Lançamento PCO (vídeo) | Exemplo em vídeo. | 243648655 |
| Outros | FAT0140 Cliente ativo/inativo RM | Manutenção só no Protheus. | 266963902 |

## 3. As 40 FAQs mais úteis para serviços

### Pedido, liberação e crédito

**1. Pedido de Venda, guia da rotina (789976267)**
Uso: referência do MATA410. ISS: B1_CODISS (código do serviço), B1_ISS (alíquota; vazio usa MV_ALIQISS), A1_RECISS (quem recolhe), F4_ISS e F4_LFISS na TES; o pedido tem "ISS incluso" e "Recolhe ISS". Atenção: se um item não consegue o lock, o pedido pode ficar gravado só em parte. Confira os itens quando houver concorrência. ⚠️ pré-2027 nos trechos de PIS/COFINS.

**2. FAT0242 Liberação e bloqueio (330839110)**
Sintoma: pedido não fica apto a faturar. Causa: bloqueio de regra, crédito ou estoque. Solução: F12 "Sugere qtde liberada" = Sim ou MATA440. Alterar e salvar o pedido estorna a liberação e refaz a análise.

**3. FAT0024 Análise de crédito (225950030)**
Sintoma: cliente bloqueia (ou não) por crédito. Causa: limite, risco ou título vencido. Solução: MV_BLOQUEI, MV_CREDCLI (C soma as lojas), MV_LIMINCR, MV_LIBNODP (TES sem duplicata), A1_LC, A1_RISCO, A1_VENCLC.

**4. Bloqueio "indevido" de crédito (239036879)**
Sintoma: libera quem devia bloquear, ou o contrário. Causa: parâmetros ou saldos errados. Solução: conferir MV_RISCOx contra A1_RISCO, E1_STATUS = A nos vencidos, A1_SALDUP e A1_SALPEDL, C5_TIPLIB.

**5. MV_AVALCRD (374309314)**
Sintoma: pedido alterado volta a pedir crédito. Causa: .F. reavalia sempre. Solução: .T. mantém a liberação se o valor não passar do último liberado. Informar C6_QTDLIB de novo. Título vencido continua bloqueando.

**6. FAT0174 C5_TIPLIB (271161013)**
Sintoma: parte do pedido libera, parte não. Causa: liberação por item. Solução: usar "por pedido" quando o serviço deve faturar inteiro.

**7. FAT0121 Legenda amarela com bloqueio (244940135)**
Sintoma: MATA410 mostra "liberado", mas não fatura. Causa: a legenda só mostra regra e verba. Solução: olhar MATA450 (crédito) e MATA455 (estoque), ou C9_BLCRED/C9_BLEST (225267046).

**8. Help A410LIBER (271676512)**
Sintoma: não exclui o pedido. Causa: há liberação na SC9. Solução: estornar a liberação até C6_QTDEMP zerar.

**9. FAT0227 Eliminar resíduo (285655735)**
Sintoma: saldo de contrato ou projeto que não vai faturar. Solução: MATA500 ou MATA410 > Excluir > Resíduo. Grava C6_BLQ = R; C5_NOTA recebe XXXXXX. Reverter exige MV_RSDOFAT e MV_ALTPED.

### Geração do documento e financeiro

**10. Documentos de saída e faturamento (789976570)**
Uso: referência das perguntas do MATA461. Ponto crítico para serviços: MV_RTIPFIN e MV_RTIPESP definem se ISS e demais impostos vão rateados nas parcelas ou só na primeira. Testar antes do go-live. ⚠️ pré-2027 na posição de PIS/COFINS.

**11. Geração de títulos ao faturar (790653376)**
Sintoma: nota sem título. Causa: TES sem duplicata, condição ou tipo de pedido. Solução: F4_DUPLIC = S, C5_CONDPAG, C5_TIPO diferente de B e D, pedido sem bloqueio.

**12. Helps de natureza A410NAT* (233761415)**
Sintoma: não grava o pedido. Causa: natureza vazia, sem uso ou bloqueada. Solução: MV_1DUPNAT / MV_2DUPNAT apontando A1_NATUREZ, C5_NATUREZ ou um código fixo. Natureza ativa.

**13. Chave duplicada na SE1, CHKE1NOTA (267791330)**
Sintoma: erro ao preparar o documento, mesmo com TES sem duplicata. Causa: SE1 compartilhada com SF2 exclusiva. Solução: alinhar o compartilhamento ou diferenciar o prefixo por filial em MV_1DUPREF (tratar também a exclusão por PE).

**14. FAT0089 Condições de pagamento (240310845)**
Sintoma: vencimento diferente do esperado. Causa: C6_ENTREG, MV_DIACONT ou dia útil. Solução: entender o tipo da condição; o ajuste de dia útil vai em E1_VENCREA. Tipo 9 usa MV_NUMPARC. PE MT461VCT altera vencimento e valor. ⚠️ pré-2027 nos trechos de PIS/COFINS.

**15. FAT0149 Adiantamento no pedido (267796506)**
Uso: sinal ou parcela antecipada de serviço. Solução: condição com E4_CTRADT; no pedido, Outras Ações > Adiantamento. Compensa na 1ª parcela. Para desvincular depois de faturar, excluir a nota.

**16. FAT0129 NCC (253988395)**
Uso: devolução ou estorno de venda. Solução: TES de saída com duplicata e TES de devolução ligada; devolver no documento de entrada; MV_CMPDEVV compensa automático (devolução parcial não).

**17. FAT0008 Aglutinar pedidos e itens (225264286)**
Sintoma: saem várias notas. Causa: datas de entrega diferentes nos itens, lotes ou condições distintas. Solução: igualar C6_ENTREG e usar a aglutinação na geração.

**18. FAT0195 Nota maior que o pedido (272412132)**
Sintoma: total da nota não bate com o pedido. Causa: o pedido não soma impostos. Solução: usar a planilha financeira antes de faturar; conferir TES e cliente.

### Numeração e concorrência

**19. FAT0002 Help A460FLOCK (224452632)**
Causa: série não encontrada ou travada. Solução: SX5 tabela 01 no mesmo modo do faturamento (ou PE CHGX5FIL), MV_NUMITEN exclusivo, MV_ESPECIE só com séries existentes. Muito volume: MV_TPNRNFS = 3 (SD9). Não mude o compartilhamento da SX5 em produção.

**20. FAT0049 Controle de numeração (329024579)**
Uso: escolher o modelo antes do go-live. 1 = SX5 (trava mais), 2 = License Server, 3 = SD9. Séries sempre na SX5. PEs: SX5NOTA, M461SER. Recomenda MV_FATTRAV = 4.

**21. FAT0005 Reutilizar número (225263579)**
Sintoma: número pulado de nota não transmitida. Solução: excluir no MATA521 e digitar o número na janela de série. Com SD9, MV_MUDANUM = .T. Bloqueie a edição pelo acesso 50 (237398596).

**22. Impedir data retroativa (272705839)**
Solução: tirar o acesso 51. Vale só no MATA460A. Pelo MATA410, negar "Preparar Doc. de Saída" por privilégio ou usar o PE M460MKB.

**23. FAT0147 Hora da nota e rejeição 703 (267794836)**
Causa: fuso ou relógio errado. Solução: MV_HORARMT (1 estação, 2 servidor, 3 fuso da filial), relógio do servidor, excluir e gerar de novo.

### Exclusão, cancelamento e NFS-e

**24. FAT0150 Prazo para excluir NFS (267797581)**
Sintoma: help de prazo por município. Causa: MV_EXCNFS e MV_TIPOPRZ (1 = dia do mês seguinte, 2 = dias após emissão); EXCNFS = 0 impede. Solução: ajustar conforme a lei municipal; ISS vencido pede processo administrativo ou nota substituta (MV_VLDSBT).

**25. FAT0191 Job FATJOBNFE (272154294)**
Uso: só excluir no ERP depois do cancelamento autorizado. Solução: MV_CANNFSE = .T. (NFS-e) e MV_CANCNFE = .T. (NF-e); com várias filiais, um job por filial no appserver.ini. A nota precisa estar autorizada.

**26. FAT0265 Help BAIXAPARC (384589477)**
Causa: há baixa no título da nota. Solução: cancelar a baixa. Checar SE5, impostos na SE2, borderô (SEA), tarifa e renegociação.

**27. FAT0216 Baixa estornada ainda bloqueia (279170852)**
Causa: estorno não contabilizado (E5_LA vazio). Solução: contabilizar o estorno. A FAQ sugere marcar E5_LA = S; isso é alteração direta em tabela, só com aprovação e teste.

**28. FAT0258 Nota excluída e autorizada (364928856)**
Sintoma: ERP sem a nota que existe no fisco. Solução: voltar a data-base, refaturar com o mesmo número e monitorar no NFESEFAZ. Prevenção: FATJOBNFE. Para NFS-e, o texto não descreve o caminho.

**29. FAT0141 Documentos relacionados (266979207)**
Causa: existe nota de complemento. Solução: achar por D2_NFORI e excluir o complemento antes.

### Contabilização

**30. FAT0185 Número da NFS-e na contabilidade (271676309)**
Causa: a prefeitura devolve o número depois. Solução: contabilizar off-line após a transmissão e usar F2_NFELETR no histórico (LP 610/620).

**31. Integração Faturamento x CTB (567765339)**
Uso: pré-requisitos: calendário, moeda, plano, amarração e LPs. Erro "Alias does not exist: TBNFE": MV_CTBNFSE = 2.

**32. FAT0124 LPs do Faturamento (244940386)**
Uso: 610/620 nota, 630/635 exclusão, 612/621 pedido. LPs de exclusão só contabilizam on-line.

**33. Contabilizar impostos (821172627)**
Sintoma: LP on-line sai zerada. Causa: SF3/SFT ainda não gravadas. Solução: usar campos de SD2/SF2 ou MaFisRet.

**34. FAT0283 Contabilização não pode ser executada (438288185)**
Causa: multithread (MV_CNFSTHR > 1) com MV_ALTLCTO ligado. Solução: MV_ALTLCTO = N e MV_PRELAN = D.

### Reforma, comissões e preço

**35. FAT0323 Eventos IBS/CBS (1101859672)**
Uso: eventos da NF-e modelo 55 pelo Monitor de Eventos (TAFA635), como o 112150 (nova previsão de entrega em venda antecipada). Serviço com NFS-e: a página não trata.

**36. FAT0036 Hierarquia da comissão (232818579)**
Sintoma: percentual inesperado. Ordem: C6_COMIS1, B1_COMIS, C5_COMIS1, A1_COMIS (exige A1_VEND), A3_COMIS.

**37. FAT0052 Comissões (235598457)**
Solução: MV_TPCOMIS (O on-line, B lote), A3_ALEMISS e A3_ALBAIXA somando 100%, FINA440 recalcula, campos A3_ definem impostos na base (ISS: A3_ISS). ⚠️ pré-2027: A3_PISCOF.

**38. FAT0035 Descontos (225266984)**
Sintoma: valor unitário muda. Causa: desconto incide sobre o preço de lista. Desconto financeiro (C5_DESCFI) não vai para a nota; só na baixa. Regra de desconto ocupa C5_DESC4 e pode zerar descontos manuais.

### Erros de base

**39. FAT0241 Registro bloqueado (329024248)**
Causa: outro usuário, job ou PE segurando o lock. Solução: ver locks no DBAccess Monitor; MV_FATTRAV = 4; MV_GNRENF = .T.; testar sem customização.

**40. FAT0240 EOF em MSRLOCK (235575485)**
Causa: registro que o processo espera não existe (cliente, TES, produto, condição) ou PE desposicionou a tabela. Solução: ler msrlock.eof na \system, reproduzir em homologação com RPO padrão.

## 4. Padrões recorrentes

| Sintoma que mais aparece | O que costuma resolver | Exemplos (pageId) |
|---|---|---|
| Pedido não fatura (crédito, estoque, regra) | Ler a SC9; revisar MV_BLOQUEI, risco, títulos vencidos, F4_ESTOQUE; FATA210 para regra | 330839110, 225267046, 239036879, 239036876 |
| Liberação some ao alterar o pedido | É o padrão; informar C6_QTDLIB de novo; avaliar MV_AVALCRD | 374309314, 330839110 |
| Numeração errada, pulada ou travada | Identificar MV_TPNRNFS; SX5 no compartilhamento certo; SD9 para volume | 329024579, 224452632, 439353768 |
| Não exclui documento de saída | Cancelar baixas; excluir complemento; respeitar prazo de NFS; excluir na rotina de origem | 384589477, 266979207, 267797581, 392502936 |
| Título não nasce ou sai errado | F4_DUPLIC, natureza, condição, MV_RTIPFIN/MV_RTIPESP, compartilhamento SE1 x SF2 | 790653376, 233761415, 267791330, 789976570 |
| Valor da nota difere do pedido | Planilha financeira, TES, cadastro do cliente | 272412132 |
| Lock e "registro em uso" | DBAccess Monitor, MV_FATTRAV = 4, revisar PEs, estoque tardio (MV_NFS_JOB) | 329024248, 630367439, 58098378 |
| Erro de integridade (EOF, help de base) | Achar o registro ausente; testar em RPO padrão; dicionário atualizado | 235575485, 516220090 |
| Arredondamento e casas decimais | Grupos de campos; igualar casas em C6, D2 e D1 | 237371831, 274322792, 225950405 |
| Contabilização off-line falha | Parâmetros do multithread; um agendamento por filial | 438288185, 356815352, 253988824 |

Observações para o projeto:

- A base de FAQs é muito voltada a mercadoria (estoque, frete, poder de terceiros). Para serviços, o grosso útil está em crédito, numeração, exclusão, título e contabilização.
- Há pouca coisa sobre NFS-e: prazo de exclusão, job de cancelamento e número na contabilidade. Transmissão e rejeições de NFS-e não estão nestas FAQs.
- Há pouca coisa sobre reforma: só os eventos IBS/CBS (1101859672). CBS/IBS no cálculo vêm de outras fontes.
- Muitas páginas ainda citam P11 e MP11. Confirme o comportamento na 12.1.2510.
- Algumas FAQs sugerem alterar tabela direto (E5_LA, C9, numeração). Trate como contorno, com backup, homologação e aprovação.
