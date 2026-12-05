# Fórmulas de lançamento padrão (LP): rascunho de consulta

> Juntadas em 05/12/2026 a partir das abas soltas do Notepad++ do Robson. São fórmulas simples, de rascunho.
> Contas contábeis, códigos de fornecedor, naturezas e TES que eram de clientes viraram `<CONTA>`, `<NAT>`, `<TES>` etc.
> Não há senha, CPF/CNPJ, URL nem nome de cliente aqui. Conferir sempre os campos no SX3 antes de usar.
> Legenda: ⚠️ = a fórmula original tinha erro; aqui já está a versão corrigida.

## 1. Histórico (texto do lançamento)

```advpl
// Entrada de NF: série (ou "NF") + doc + fornecedor + produto + centro de custo
IF(SD1->D1_SERIE=="   ","NF",SD1->D1_SERIE)+" - "+ALLTRIM(SD1->D1_DOC)+" FORN "+SUBSTR(SA2->A2_NOME,1,15)+" - "+SUBSTR(SB1->B1_DESC,1,15)+" - "+SUBSTR(POSICIONE("CTT",1,xFILIAL("CTT")+SD1->D1_CC,"CTT_DESC01"),1,20)

// Retenção de IRRF na entrada
"RET IRRF "+IF(SD1->D1_SERIE=="   ","NF",SD1->D1_SERIE)+" - "+ALLTRIM(SD1->D1_DOC)+" - "+SUBSTR(ALLTRIM(SA2->A2_NOME),1,20)+" - "+SUBSTR(SB1->B1_DESC,1,20)

// Cabeçalho da NF de entrada (espécie + número + nº do fornecedor)
SF1->F1_ESPECIE+" "+CNFISCAL+" "+ALLTRIM(GDFIELDGET("F1_NFORNEC"))

// Baixa / pagamento a pagar
"BX NR "+SE2->E2_TIPO+" "+ALLTRIM(SE2->E2_NUM)+" "+ALLTRIM(SA2->A2_NOME)+" - "+SUBSTR(POSICIONE("CTT",1,xFILIAL("CTT")+SE2->E2_CCUSTO,"CTT_DESC01"),1,20)   // ⚠️ faltava fechar o ALLTRIM
"PGTO "+SE2->E2_TIPO+" "+ALLTRIM(SE2->E2_NUM)+" - "+SUBSTR(SA2->A2_NOME,1,25)+" - "+SUBSTR(POSICIONE("CTT",1,xFILIAL("CTT")+SE2->E2_CCUSTO,"CTT_DESC01"),1,20)
"BX BOR "+SE2->E2_NUMBOR+" TIT -"+SE2->E2_PREFIXO+"-"+SE2->E2_NUM+"-"+SE2->E2_PARCELA+"-"+SE2->E2_FORNECE+"-"+SE2->E2_LOJA+"-"+SA2->A2_NOME
"VLR TITULO N. "+ALLTRIM(SE2->E2_NUM)+", "+ALLTRIM(SED->ED_DESCRIC)+", "+ALLTRIM(SA2->A2_NOME)
"VLR IRRF . "+ALLTRIM(SE2->E2_NUM)+", "+ALLTRIM(SED->ED_DESCRIC)+", "+ALLTRIM(SA2->A2_NOME)
SUBS("IRPJ "+ALLTRIM(SE2->E2_TIPO)+"-"+ALLTRIM(SE2->E2_NUM)+"-"+ALLTRIM(SE2->E2_FORNECE)+"-"+ALLTRIM(SA2->A2_NOME),1,40)
"COMP REF "+SUBSTR(SE5->E5_DOCUMEN,1,12)+" ADTO "+ALLTRIM(SA2->A2_NOME)+" "+SE2->E2_TIPO+" "+SE2->E2_NUM   // compensação de adiantamento

// Baixa a receber
"BX "+SE1->E1_PREFIXO+" "+SE1->E1_NUM+" "+ALLTRIM(SA1->A1_NOME)

// Pedido de compra (SCH = rateio do pedido)
"PED NR "+SCH->CH_PEDIDO+" "+SC7->C7_DESCRI+" "+ALLTRIM(SC7->C7_JUSTIFI)+" FORN "+SCH->CH_FORNECE+"-"+SCH->CH_LOJA+" "+POSICIONE("SA2",1,xFILIAL("SA2")+SCH->CH_FORNECE,"A2_NREDUZ")

// Pedido de venda
"PED VD "+SC6->C6_NUM+" PRD "+ALLTRIM(SC6->C6_PRODUTO)
"PED VD C/RATEIO "+SC6->C6_NUM+" PRD "+ALLTRIM(SC6->C6_PRODUTO)+" "+ALLTRIM(SA1->A1_NOME)

// Transferência entre filiais (LP 650 entrada / saída)
"NF TRANSF MERC ENTRE FILIAIS - "+SD1->D1_SERIE+"-"+SD1->D1_DOC+"-"+SD1->D1_CF+"-"+SD1->D1_FORNECE+"-"+SD1->D1_LOJA+"-"+ALLTRIM(SA2->A2_NOME)
"NF TRANSF MERC ENTRE FILIAIS - "+SD2->D2_SERIE+"-"+SD2->D2_DOC+"-"+SD2->D2_CF+"-"+SD2->D2_CLIENTE+"-"+SD2->D2_LOJA+"-"+ALLTRIM(SA1->A1_NOME)

// Ativo Fixo: baixa com depreciação
"BX DEPREC "+ALLTRIM(SN3->N3_CBASE)+"/"+SN3->N3_ITEM+" CF NF "+SN4->N4_NOTA
```

## 2. Buscas com POSICIONE (descrição, conta, centro de custo)

```advpl
POSICIONE("CTT",1,xFILIAL("CTT")+SD1->D1_CC,"CTT_DESC01")            // descrição do CC (trocar por SE2->E2_CCUSTO, SC7->C7_CC...)
POSICIONE("SB1",1,xFILIAL("SB1")+SD1->D1_COD,"B1_DESC")              // descrição do produto
POSICIONE("SA2",1,xFILIAL("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA,"A2_NREDUZ")
POSICIONE("SA2",1,xFILIAL("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA,"A2_CGC")
POSICIONE("SED",1,xFILIAL("SED")+SE2->E2_NATUREZ,"ED_CONTA")         // conta da natureza
POSICIONE("SED",1,xFILIAL("SED")+SE5->E5_NATUREZ,"ED_CCD")           // CC padrão da natureza
POSICIONE("SA6",1,xFILIAL("SA6")+SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA,"A6_CONTA")   // conta do banco
POSICIONE("SC5",1,xFILIAL("SC5")+SD2->D2_PEDIDO,"C5_NATUREZ")        // natureza do pedido na saída

// Nome do fornecedor OU do cliente, conforme o tipo da NF de entrada (B/D usa SA1)
IF(!SF1->F1_TIPO$"B|D",POSICIONE("SA2",1,xFILIAL("SA2")+SF1->(F1_FORNECE+F1_LOJA),"A2_NREDUZ"),POSICIONE("SA1",1,xFILIAL("SA1")+SF1->(F1_FORNECE+F1_LOJA),"A1_NREDUZ"))

// CC do movimento ou, se vazio, o da natureza
IF(EMPTY(SE5->E5_CCD),POSICIONE("SED",1,xFILIAL("SED")+SE5->E5_NATUREZ,"ED_CCD"),SE5->E5_CCD)
IIF(EMPTY(SE1->E1_CCUSTO),SED->ED_CCD,SE1->E1_CCUSTO)
```

## 3. Compras / entradas (SD1, SF1, SF4)

```advpl
// Custo de entrada: total - desconto + frete + IPI não creditado - ICMS creditado
(SD1->D1_TOTAL-SD1->D1_VALDESC+SD1->D1_VALFRE)+IIF(SF4->F4_CREDIPI=="N",SD1->D1_VALIPI,0)-IIF(SF4->F4_CREDICM=="S",SD1->D1_VALICM,0)
// ⚠️ o original somava o IPI quando F4_CREDIPI=="S"; IPI creditado não entra no custo. Conferir a regra do cliente.

// Compra para ativo (CFOP x556 = uso e consumo; x551 = ativo), sem rateio
IIF(!SD1->D1_RATEIO$"1".AND.SUBS(SD1->D1_CF,2,3)$"556",SD1->(D1_TOTAL-D1_VALDESC+D1_VALFRE+D1_SEGURO+D1_DESPESA+D1_VALIPI)+IIF(SF4->F4_INCSOL="S",SD1->D1_ICMSRET,0),0)
IIF(!SD1->D1_RATEIO$"1".AND.SUBS(SD1->D1_CF,2,3)$"556",SD1->D1_VALDESC,0)       // desconto separado

// Ativo: com rateio pega o SDE, sem rateio pega o item
IF(SD1->D1_RATEIO="2",IF(SF4->F4_ATUATF="S".AND.SF4->F4_CF="1551",SD1->D1_TOTAL,0),0)
IF(SD1->D1_RATEIO="1",IF(SF4->F4_ATUATF="S".AND.SF4->F4_CF="1551",SDE->DE_CUSTO1,0),0)

// PIS/COFINS com crédito (CST 50 a 56)
IF(SF4->F4_CSTPIS$"50/51/52/53/54",SD1->D1_VALIMP6,0)     // ⚠️ original usava == com lista e D1_VAMLIMP6
IF(SF4->F4_CSTCOF$"50/51/52/53/54",SD1->D1_VALIMP5,0)

// Custo por TES (transferência)
IIF(ALLTRIM(SD1->D1_TES)$"<TES>".AND.SD1->D1_RATEIO$"2/ ",SD1->D1_CUSTO1,0)

// Conta conforme o tipo de resultado do CC (campo customizado no CTT)
IF(CTT->CTT_YRESUL=="1",SB1->B1_CTAESTQ,IF(CTT->CTT_YRESUL=="2",SB1->B1_YDESADM,IF(CTT->CTT_YRESUL=="3",SB1->B1_YDESOPE,SB1->B1_YATIVO)))

// Conta do produto ou, se vazia, a conta de despesa
IIF(EMPTY(SB1->B1_CONTA),SB1->B1_YDESOPE,SB1->B1_CONTA)
```

## 4. Faturamento / saídas (SD2, SC6, SF2)

```advpl
// Impostos da saída por CST
IF(SF4->F4_CSTPIS=="01",SD2->D2_VALIMP6,0)
IF(SF4->F4_CSTCOF=="01",SD2->D2_VALIMP5,0)
IF(SF4->F4_CSTISS$"00/01/02",SD2->D2_VALISS,0)            // ⚠️ original usava ==

// Excluir CFOP de remessa (ex.: 6920) do valor
IF(ALLTRIM(SD2->D2_CF)=="6920",0,SD2->D2_TOTAL)
// ICMS-ST (sit. trib. 60) separado
IF(ALLTRIM(SD2->D2_CF)=="6920",0,IF(SF4->F4_SITTRIB=="60",SD2->D2_TOTAL+SD2->D2_VALICM+SD2->D2_ICMSRET,0))

// ISS retido pelo tomador: conta do cliente ou ISS a recolher
IIF(POSICIONE("SC5",1,xFILIAL("SC5")+SD2->D2_PEDIDO,"C5_RECISS")=="1",SA1->A1_CONTA,"<CONTA_ISS_RECOLHER>")
// ⚠️ o original usava o índice 3 do SC5 com cliente+loja+pedido; o índice 1 (filial+pedido) é o mais simples.

// Pedido de venda com rateio (AGG)
IF(SC6->C6_RATEIO$"1",(SC6->C6_VALOR/100)*AGG->AGG_PERC,0)
IF(SC6->C6_RATEIO$"1",0,SC6->C6_VALOR)

// Devolução com IPI (CFOP 5551/5556/6551/6556...)
IIF(ALLTRIM(SD2->D2_CF)$"5551/5556/6551/6556/7551/7556",IF(SD2->D2_TIPO$"D".AND.SF4->F4_IPI$"S".AND.SF4->F4_CREDIPI$"S",SD2->D2_VALIPI,0),0)
```

## 5. Contas a pagar (SE2, SE5, FK2)

```advpl
// Título sem taxa (TX vai para a conta da natureza)
IIF(ALLTRIM(SE2->E2_TIPO)$"TX",0,SE2->E2_VALOR)
IIF(ALLTRIM(SE2->E2_TIPO)$"TX",SE2->E2_VALOR,0)          // ⚠️ original: SE->E2_VALOR
IIF(ALLTRIM(SE2->E2_TIPO)$"TX",SED->ED_CONTA," ")

// Baixa normal: ignora PA/NDF e motivos que não movimentam banco
IIF(ALLTRIM(SE2->E2_TIPO)$"PA/NDF",0,IIF(!FK2->FK2_MOTBX$"NOR/DEB",0,FK2->FK2_VALOR))
IIF(!(ALLTRIM(SE2->E2_TIPO)$"NDF/PA/TX/INS/ISS").AND.!(SE5->E5_MOTBX$"FAT/DAC/CEC").AND.EMPTY(SE5->E5_NUMCHEQ).AND.EMPTY(SE5->E5_DOCUMEN).AND.EMPTY(SE5->E5_AGLIMP),SE5->E5_VALOR,0)

// Valor só quando o título está em borderô
IIF(!EMPTY(SE2->E2_NUMBOR),SE2->E2_VALOR,0)

// Empréstimos e financiamentos (tipos EMP/CSR/FIN; IOF e taxa em campos customizados)
IF(SE2->E2_TIPO$"EMP/CSR/FIN",SE2->E2_VALOR,0)
IF(SE2->E2_TIPO$"EMP/CSR/FIN",SED->ED_DEBITO,SA2->A2_CONTA)      // ⚠️ original usava == com a lista

// Conta: folha (FOL/ADI/GPE) pela natureza, demais pelo fornecedor
IIF(ALLTRIM(SE2->E2_PREFIXO)$"FOL/ADI/GPE",SED->ED_CREDIT,SA2->A2_CONTA)

// Excluir naturezas por grupo (3 primeiros dígitos)
IIF(SUBSTR(SE5->E5_NATUREZ,1,3)$"<GRUPOS_NAT>",0,SE5->E5_VALOR)

// Pagamento líquido com exceções (fornecedores, conciliação, desconto/juros/multa, sem rateio)
SE2->(IIF(ALLTRIM(E2_FORNECE)$"<FORNECEDORES>".OR.EMPTY(SE5->E5_RECONC).OR.(E2_DESCONT+E2_JUROS+E2_MULTA>0).OR.E2_RATEIO=="N",0,E2_VALLIQ))
```

## 6. Contas a receber (SE1, FK1)

```advpl
IIF(ALLTRIM(SE1->E1_TIPO)$"NCC/R$/RA",0,IIF(ALLTRIM(FK1->FK1_MOTBX)$"NOR/ISS",FK1->FK1_VALOR,0))
IIF(ALLTRIM(SE5->E5_NATUREZ)$"<NAT>",SA1->A1_CONTA,SED->ED_CONTA)
IIF(ALLTRIM(SED->ED_CALCISS)$"S",SA1->A1_CONTA,"<CONTA_ISS>")
IF(EMPTY(SE1->E1_OCORREN),"01",SE1->E1_OCORREN)           // ocorrência CNAB padrão
SUBSTR(SE1->E1_NUM,2,8)+SE1->E1_PARCELA
RIGHT(ALLTRIM(SE1->E1_NUMBCO),8)                         // últimos 8 dígitos do nosso número
```

## 7. Ativo Fixo (SN3, SN4, SN1)

```advpl
// Baixa: valor original, depreciação acumulada e residual
IIF(SN3->N3_BAIXA=="1".AND.SN4->N4_TIPOCNT=="1",SN3->N3_VORIG1,0)
IIF(SN3->N3_BAIXA=="1",SN3->N3_VRDACM1,0)
IIF(SN3->N3_BAIXA=="1",SN3->N3_VORIG1-SN3->N3_VRDACM1,0)

// Por motivo da movimentação
IF(SN4->N4_MOTIVO=="01",SN3->N3_VORIG1+SN3->N3_VRCACM1+SN3->N3_AMPLIA1,0)
IF(SN4->N4_MOTIVO=="05",SN4->N4_VLROC1,0)                 // ⚠️ original: SUBSTR(SN4->N4_MOTIVO) sem posição
IIF(ALLTRIM(SN4->N4_TIPOCNT)$"3",SN4->N4_VLROC1,0)

// Código do bem a partir do grupo (gatilho customizado)
U_GATCDBEM(M->N1_GRUPO,M->N1_SUBGRUP)
SUBSTR(SN1->N1_CBASE,1,4)
```

## 8. Caixinha (SEU)

```advpl
IF(SUBS(M->EU_CCD,1,2)=="02",POSICIONE("SED",1,xFILIAL("SED")+M->EU_XNATURE,"ED_CONTA"),"")   // ⚠️ original: IFF e sem o "senão"
```

## 9. Folha (SRZ, SRV, SRA)

```advpl
IF(POSICIONE("SRV",1,xFILIAL("SRV")+SRZ->RZ_PD,"RV_LCTOP")$"A01",SRZ->RZ_VAL,0)       // por código de LP da verba (A01..A04)
IF(POSICIONE("SRV",1,xFILIAL("SRV")+SRZ->RZ_PD,"RV_TIPOCOD")$"1",SRZ->RZ_VAL,0)       // 1 provento, 2 desconto, 3 base
IF(ALLTRIM(SRZ->RZ_PD)$"<VERBAS>",0,IF(POSICIONE("SRV",1,xFILIAL("SRV")+SRZ->RZ_PD,"RV_LCTOP")$"A01",SRZ->RZ_VAL,0))
IF(POSICIONE("SRA",1,xFILIAL("SRA")+SRZ->RZ_MAT,"RA_CATFUNC")$"P","<CONTA_PRO_LABORE>","<CONTA_SALARIOS>")
```

## 10. Compras com orçamento (SC1, AK5) e validações de campo

```advpl
IF(SUBSTR(SC1->C1_ITEMCTA,1,3)$"CPX",SC1->C1_QUANT*SC1->C1_VUNIT,0)                   // capex pelo item contábil
IF(AK5->AK5_YCTLOR$"N",0,IF(SUBSTR(SC1->C1_ITEMCTA,1,3)$"CPX",SC1->C1_QUANT*SC1->C1_VUNIT,0))
POSICIONE("CT1",1,xFILIAL("CT1")+SC1->C1_CONTA,"CT1_YCTLOR")

// Validações (X3_VALID)
VAZIO() .OR. ExistCpo("SX5","2"+M->C1_RATEIO)
M->B1_TIPO $ "MP,SV,PI,OI,MO,BN,EP"

// Natureza do fornecedor conforme Simples Nacional / PJ
IF(M->A2_SIMPNAC=="1","<NAT_SIMPLES>",IF(M->A2_TIPO=="J","<NAT_PJ>","<NAT_PF>"))
// Raiz do CNPJ / CPF para agrupar
IF(M->A2_TIPO$"J/X",SUBSTR(M->A2_CGC,9,4),SUBSTR(M->A2_CGC,9,3)+"0")
```

## 11. Configurador de Tributos (FISA170): base de cálculo

```text
( O:VAL_MERCADORIA + O:FRETE + O:SEGURO + O:DESPESAS + O:VAL_II ) -
( O:DESCONTO + O:VAL_PS2 + O:VAL_CF2 + O:VAL_ICMS + O:VAL_DIFAL + O:VAL_FECP + O:VAL_FCPDIF + O:VAL_ISS + T:VAL:000021 )
```
Ver a gramática em [configurador-tributos-formulas.md](configurador-tributos-formulas.md).

## Erros comuns vistos nas abas
- `campo=="A/B/C"` compara com o texto inteiro; para lista use `campo$"A/B/C"`.
- `IFF` não existe: é `IF` ou `IIF`.
- `SUBSTR(campo)` sem posição e tamanho dá erro.
- Alias errado (`SE->`, `SB1C1_`) e parênteses ou aspas sem fechar.
- Conta fixa no meio da fórmula (`"211030005"`) prende o LP ao plano de um cliente: prefira o campo de conta do cadastro (SED, SA1, SA2, SB1, SA6).
- `THREAD ERROR ... invalid field name in Alias SCH->CH_ITEMCTA on TRANSLCTA`: o LP usava um campo que não existe no SCH daquele release.
