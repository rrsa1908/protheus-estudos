#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
+----------------------------------------------------------------------------+
!                         FICHA TECNICA DO PROGRAMA                          !
+----------------------------------------------------------------------------+
!   DADOS DO PROGRAMA                                                        !
+------------------+---------------------------------------------------------+
!Tipo              ! Relatorio                                               !
+------------------+---------------------------------------------------------+
!Modulo            ! FIN - FINANCEIRO                                        !
+------------------+---------------------------------------------------------+
!Nome              ! RELCAR01.PRW                                            !
+------------------+---------------------------------------------------------+
!Descricao         ! Composicao do Contas a Receber em Aberto (teste)        !
+------------------+---------------------------------------------------------+
!Autor             !                                                         !
+------------------+---------------------------------------------------------+
!Data de Criacao   ! 01/09/2026                                              !
+------------------+---------------------------------------------------------+
!   ATUALIZACOES                                                             !
+-------------------------------------------+-----------+-----------+--------+
!   Descricao detalhada da atualizacao      !Nome do    ! Analista  !Data da !
!                                           !Solicitante! Respons.  !Atualiz.!
+-------------------------------------------+-----------+-----------+--------+
|											|			|			|		 |
+-------------------------------------------+-----------+-----------+--------+
*/

// -------------------------------------------------------------------------------------------------
// Objetivo: listar os titulos de SE1 (Contas a Receber) com saldo em aberto (E1_SALDO > 0),
//           agrupados por cliente, com subtotal por cliente e total geral.
//           E' um relatorio simples de teste (sem tela de parametros) - filial corrente,
//           todos os clientes/titulos em aberto na data base do sistema.
// -------------------------------------------------------------------------------------------------

User Function RELCAR01()

Local oReport

oReport := ReportDef()
oReport:PrintDialog()

Return

***************************
Static Function ReportDef()
***************************

Local oReport
Local oSection

oReport := TReport():New("RELCAR01","Composicao do Contas a Receber em Aberto","",{|oReport| PrintReport(oReport)},"Composicao do Contas a Receber em Aberto")
oSection := TRSection():New(oReport,"Titulos em Aberto","SE1")

TRCell():New(oSection,"PREFIXO"  ,"SE1","Prefixo"      ,"@!"           ,3 ,.F.,)
TRCell():New(oSection,"NUM"      ,"SE1","Numero"       ,"@!"           ,9 ,.F.,)
TRCell():New(oSection,"PARCELA"  ,"SE1","Parc"         ,"@!"           ,3 ,.F.,)
TRCell():New(oSection,"TIPO"     ,"SE1","Tipo"         ,"@!"           ,3 ,.F.,)
TRCell():New(oSection,"CLIENTE"  ,"SE1","Cliente"      ,"@!"           ,6 ,.F.,)
TRCell():New(oSection,"LOJA"     ,"SE1","Loja"         ,"@!"           ,4 ,.F.,)
TRCell():New(oSection,"NOME"     ,"SE1","Nome"         ,"@!"           ,40,.F.,)
TRCell():New(oSection,"NATUREZ"  ,"SE1","Natureza"     ,"@!"           ,10,.F.,)
TRCell():New(oSection,"EMISSAO"  ,"SE1","Emissao"      ,"@D"           ,8 ,.F.,)
TRCell():New(oSection,"VENCTO"   ,"SE1","Vencimento"   ,"@D"           ,8 ,.F.,)
TRCell():New(oSection,"DIASATR"  ,"SE1","Dias Atraso"  ,"@E 9999"      ,6 ,.F.,,"RIGHT",,"RIGHT")
TRCell():New(oSection,"VALOR"    ,"SE1","Valor Titulo" ,"@E 999,999.99",14,.F.,,"RIGHT",,"RIGHT")
TRCell():New(oSection,"SALDO"    ,"SE1","Saldo Aberto" ,"@E 999,999.99",14,.F.,,"RIGHT",,"RIGHT")

Return oReport

********************************************************************

Static Function PrintReport(oReport)

Local oSection    := oReport:Section(1)
Local cQuery      := ""
Local cCliAnt      := ""
Local nSubTotal    := 0
Local nTotGeral    := 0
Local nDiasAtraso  := 0
Local dDataBase    := Date()

oSection:BeginQuery()

cQuery := " SELECT E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_CLIENTE, E1_LOJA, "
cQuery += " A1_NOME, E1_NATUREZ, E1_EMISSAO, E1_VENCTO, E1_VALOR, E1_SALDO "
cQuery += " FROM " + RetSqlName("SE1") + " SE1 "
cQuery += " INNER JOIN " + RetSqlName("SA1") + " SA1 "
cQuery += "   ON SA1.A1_FILIAL = SE1.E1_FILIAL "
cQuery += "  AND SA1.A1_COD    = SE1.E1_CLIENTE "
cQuery += "  AND SA1.A1_LOJA   = SE1.E1_LOJA "
cQuery += "  AND SA1.D_E_L_E_T_ <> '*' "
cQuery += " WHERE SE1.E1_FILIAL = '"+xFilial("SE1")+"' "
cQuery += "   AND SE1.E1_SALDO  > 0 "
cQuery += "   AND SE1.D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY A1_NOME, SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_VENCTO "

TCQuery cQuery NEW ALIAS "TMP1"

oSection:EndQuery()

dbSelectArea("TMP1")
dbGoTop()

oReport:SetMeter(TMP1->(RecCount()))
oSection:Init()

While (!TMP1->(Eof()))

	If oReport:Cancel()
		Exit
	EndIf

	// Quebra por cliente: imprime subtotal do cliente anterior antes de trocar
	If cCliAnt <> (TMP1->E1_CLIENTE+TMP1->E1_LOJA) .And. !Empty(cCliAnt)
		oSection:Cell("NOME")   :SetValue("TOTAL CLIENTE")
		oSection:Cell("SALDO")  :SetValue(nSubTotal)
		oSection:PrintLine()
		nSubTotal := 0
	EndIf

	nDiasAtraso := If(dDataBase > STOD(TMP1->E1_VENCTO), dDataBase - STOD(TMP1->E1_VENCTO), 0)

	oSection:Cell("PREFIXO") :SetValue(TMP1->E1_PREFIXO)
	oSection:Cell("NUM")     :SetValue(TMP1->E1_NUM)
	oSection:Cell("PARCELA") :SetValue(TMP1->E1_PARCELA)
	oSection:Cell("TIPO")    :SetValue(TMP1->E1_TIPO)
	oSection:Cell("CLIENTE") :SetValue(TMP1->E1_CLIENTE)
	oSection:Cell("LOJA")    :SetValue(TMP1->E1_LOJA)
	oSection:Cell("NOME")    :SetValue(TMP1->A1_NOME)
	oSection:Cell("NATUREZ") :SetValue(TMP1->E1_NATUREZ)
	oSection:Cell("EMISSAO") :SetValue(SUBSTR(TMP1->E1_EMISSAO,7,2)+"/"+SUBSTR(TMP1->E1_EMISSAO,5,2)+"/"+SUBSTR(TMP1->E1_EMISSAO,1,4))
	oSection:Cell("VENCTO")  :SetValue(SUBSTR(TMP1->E1_VENCTO,7,2)+"/"+SUBSTR(TMP1->E1_VENCTO,5,2)+"/"+SUBSTR(TMP1->E1_VENCTO,1,4))
	oSection:Cell("DIASATR") :SetValue(nDiasAtraso)
	oSection:Cell("VALOR")   :SetValue(TMP1->E1_VALOR)
	oSection:Cell("SALDO")   :SetValue(TMP1->E1_SALDO)

	oSection:PrintLine()

	nSubTotal := nSubTotal + TMP1->E1_SALDO
	nTotGeral := nTotGeral + TMP1->E1_SALDO
	cCliAnt   := TMP1->E1_CLIENTE+TMP1->E1_LOJA

	dbSelectArea("TMP1")
	TMP1->(DbSkip())
EndDo

// Subtotal do ultimo cliente da lista
If !Empty(cCliAnt)
	oSection:Cell("NOME")  :SetValue("TOTAL CLIENTE")
	oSection:Cell("SALDO") :SetValue(nSubTotal)
	oSection:PrintLine()
EndIf

// Total geral
oSection:Cell("NOME")  :SetValue("TOTAL GERAL")
oSection:Cell("SALDO") :SetValue(nTotGeral)
oSection:PrintLine()

dbSelectArea("TMP1")
TMP1->(DbCloseArea())

oSection:Finish()

Return
