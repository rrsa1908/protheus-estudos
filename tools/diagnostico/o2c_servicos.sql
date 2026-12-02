/* =====================================================================
   Diagnóstico do ciclo O2C (contrato -> medição -> pedido -> NF -> título
   -> recebimento -> contabilização) numa base Protheus (MSSQL).

   SOMENTE LEITURA: só SELECT. Não altera nada.

   Uso (sqlcmd):
     sqlcmd -S <servidor> -E -d <banco> -W -s "|" -f 65001 -i o2c_servicos.sql ^
            -v SUF=990 FIL=01 DATA=20261130
     (-f 65001: o arquivo é UTF-8; sem isso os acentos das mensagens saem trocados)

     SUF  = sufixo das tabelas da empresa (ex.: 990 = grupo 99; 010 = grupo 01)
     FIL  = filial (ex.: 01)
     DATA = data de referência AAAAMMDD (normalmente o último dia do mês)

   Cada bloco começa com Qnn e diz o que indica um resultado não vazio.
   ===================================================================== */
SET NOCOUNT ON;

PRINT '=== Q01 Contratos de VENDA vigentes com data final vencida (renovar, aditar ou encerrar)';
SELECT CN9_NUMERO contrato, CN9_REVISA rev, CN9_DTINIC inicio, CN9_DTFIM fim, CN9_VLATU valor_atual
  FROM CN9$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND CN9_FILIAL = '$(FIL)'
   AND CN9_ESPCTR = '2' AND CN9_SITUAC = '05'
   AND CN9_DTFIM <> '' AND CN9_DTFIM < '$(DATA)';

PRINT '=== Q02 Parcelas do cronograma previstas até a data e ainda com saldo (receita prevista não medida)';
SELECT CNF.CNF_CONTRA contrato, CNF.CNF_NUMERO cronograma, CNF.CNF_PARCEL parcela, CNF.CNF_COMPET competencia,
       CNF.CNF_PRUMED prevista, CNF.CNF_SALDO saldo
  FROM CNF$(SUF) CNF
  JOIN CN9$(SUF) CN9 ON CN9.D_E_L_E_T_ = ' ' AND CN9.CN9_FILIAL = CNF.CNF_FILIAL
                    AND CN9.CN9_NUMERO = CNF.CNF_CONTRA AND CN9.CN9_REVISA = CNF.CNF_REVISA
 WHERE CNF.D_E_L_E_T_ = ' ' AND CNF.CNF_FILIAL = '$(FIL)'
   AND CN9.CN9_ESPCTR = '2' AND CN9.CN9_SITUAC = '05'
   AND CNF.CNF_PRUMED <> '' AND CNF.CNF_PRUMED <= '$(DATA)' AND CNF.CNF_SALDO > 0
 ORDER BY CNF.CNF_CONTRA, CNF.CNF_PRUMED;

PRINT '=== Q03 Medições de contrato de VENDA sem pedido de venda gerado (medição não encerrada ou falha na geração)';
SELECT CND.CND_CONTRA contrato, CND.CND_NUMMED medicao, CND.CND_COMPET competencia, CND.CND_DTINIC incluida,
       CND.CND_DTFIM data_final, CND.CND_VLTOT valor
  FROM CND$(SUF) CND
  JOIN CN9$(SUF) CN9 ON CN9.D_E_L_E_T_ = ' ' AND CN9.CN9_FILIAL = CND.CND_FILIAL
                    AND CN9.CN9_NUMERO = CND.CND_CONTRA AND CN9.CN9_REVISA = CND.CND_REVISA
 WHERE CND.D_E_L_E_T_ = ' ' AND CND.CND_FILIAL = '$(FIL)'
   AND CN9.CN9_ESPCTR = '2' AND CND.CND_PEDIDO = ''
   -- a ligação também pode estar só no pedido (C5_MDCONTR/C5_MDNUMED), conforme a versão
   AND NOT EXISTS (SELECT 1 FROM SC5$(SUF) C5
                    WHERE C5.D_E_L_E_T_ = ' ' AND C5.C5_FILIAL = CND.CND_FILIAL
                      AND C5.C5_MDCONTR = CND.CND_CONTRA AND C5.C5_MDNUMED = CND.CND_NUMMED);

PRINT '=== Q04 Pedidos de venda gerados por medição e ainda sem nota fiscal';
SELECT C5_NUM pedido, C5_EMISSAO emissao, C5_CLIENTE cliente, C5_LOJACLI loja, C5_MDCONTR contrato, C5_MDNUMED medicao
  FROM SC5$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND C5_FILIAL = '$(FIL)'
   AND C5_MDCONTR <> '' AND C5_NOTA = '';

PRINT '=== Q05 Notas de saída sem número de nota eletrônica nem chave (NFS-e/NF-e não autorizada ou não transmitida)';
SELECT F2_DOC doc, F2_SERIE serie, F2_ESPECIE especie, F2_EMISSAO emissao, F2_CLIENTE cliente, F2_VALBRUT valor
  FROM SF2$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND F2_FILIAL = '$(FIL)'
   AND F2_EMISSAO <= '$(DATA)'
   AND F2_NFELETR = '' AND F2_CHVNFE = '';

PRINT '=== Q06 Notas de saída com duplicata informada mas sem título no contas a receber';
SELECT F2.F2_DOC doc, F2.F2_SERIE serie, F2.F2_PREFIXO prefixo, F2.F2_DUPL duplicata, F2.F2_EMISSAO emissao, F2.F2_VALBRUT valor
  FROM SF2$(SUF) F2
 WHERE F2.D_E_L_E_T_ = ' ' AND F2.F2_FILIAL = '$(FIL)' AND F2.F2_DUPL <> ''
   AND NOT EXISTS (SELECT 1 FROM SE1$(SUF) E1
                    WHERE E1.D_E_L_E_T_ = ' ' AND E1.E1_PREFIXO = F2.F2_PREFIXO AND E1.E1_NUM = F2.F2_DUPL
                      AND E1.E1_CLIENTE = F2.F2_CLIENTE AND E1.E1_LOJA = F2.F2_LOJA);

PRINT '=== Q07 Notas de saída não contabilizadas (F2_DTLANC vazio) até a data';
SELECT F2_DOC doc, F2_SERIE serie, F2_EMISSAO emissao, F2_VALBRUT valor
  FROM SF2$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND F2_FILIAL = '$(FIL)'
   AND F2_EMISSAO <= '$(DATA)' AND F2_DTLANC = '';

PRINT '=== Q08 Títulos a receber não contabilizados (E1_LA <> S) emitidos até a data: resumo por tipo';
SELECT E1_TIPO tipo, COUNT(*) qtde, SUM(E1_VALOR) valor
  FROM SE1$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND E1_FILIAL = '$(FIL)'
   AND E1_EMISSAO <= '$(DATA)' AND E1_LA <> 'S'
 GROUP BY E1_TIPO ORDER BY valor DESC;

PRINT '=== Q09 Recebimentos (SE5) não contabilizados até a data';
SELECT E5_TIPODOC tipodoc, COUNT(*) qtde, SUM(E5_VALOR) valor
  FROM SE5$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND E5_FILIAL = '$(FIL)'
   AND E5_RECPAG = 'R' AND E5_DATA <= '$(DATA)' AND E5_SITUACA <> 'C'
   AND E5_LA <> 'S'
 GROUP BY E5_TIPODOC;

PRINT '=== Q10 Aging do contas a receber em aberto na data (títulos principais, sem abatimentos)';
SELECT faixa, COUNT(*) qtde, SUM(E1_SALDO) saldo
  FROM (SELECT E1_SALDO,
               CASE WHEN E1_VENCREA >= '$(DATA)' THEN '0 a vencer'
                    WHEN DATEDIFF(DAY, CONVERT(date, E1_VENCREA), CONVERT(date, '$(DATA)')) <= 30  THEN '1 vencido 1-30'
                    WHEN DATEDIFF(DAY, CONVERT(date, E1_VENCREA), CONVERT(date, '$(DATA)')) <= 60  THEN '2 vencido 31-60'
                    WHEN DATEDIFF(DAY, CONVERT(date, E1_VENCREA), CONVERT(date, '$(DATA)')) <= 90  THEN '3 vencido 61-90'
                    WHEN DATEDIFF(DAY, CONVERT(date, E1_VENCREA), CONVERT(date, '$(DATA)')) <= 180 THEN '4 vencido 91-180'
                    ELSE '5 vencido >180' END faixa
          FROM SE1$(SUF)
         WHERE D_E_L_E_T_ = ' ' AND E1_FILIAL = '$(FIL)' AND E1_SALDO > 0
           AND E1_TIPO NOT LIKE '%-' AND E1_TIPO NOT IN ('RA','NCC','PR')
           AND E1_VENCREA <> '' AND ISDATE(E1_VENCREA) = 1) x
 GROUP BY faixa ORDER BY faixa;

PRINT '=== Q11 Por contrato de venda: medido x pedido x faturado x títulos';
SELECT CN9.CN9_NUMERO contrato,
       (SELECT ISNULL(SUM(CND_VLTOT),0) FROM CND$(SUF) WHERE D_E_L_E_T_=' ' AND CND_FILIAL=CN9.CN9_FILIAL AND CND_CONTRA=CN9.CN9_NUMERO) medido,
       (SELECT COUNT(*) FROM SC5$(SUF) WHERE D_E_L_E_T_=' ' AND C5_FILIAL=CN9.CN9_FILIAL AND C5_MDCONTR=CN9.CN9_NUMERO) pedidos,
       (SELECT COUNT(*) FROM SC5$(SUF) WHERE D_E_L_E_T_=' ' AND C5_FILIAL=CN9.CN9_FILIAL AND C5_MDCONTR=CN9.CN9_NUMERO AND C5_NOTA<>'') pedidos_faturados,
       (SELECT ISNULL(SUM(F2.F2_VALBRUT),0) FROM SF2$(SUF) F2
         WHERE F2.D_E_L_E_T_=' ' AND F2.F2_FILIAL=CN9.CN9_FILIAL
           AND EXISTS (SELECT 1 FROM SD2$(SUF) D2 JOIN SC5$(SUF) C5 ON C5.D_E_L_E_T_=' ' AND C5.C5_FILIAL=D2.D2_FILIAL AND C5.C5_NUM=D2.D2_PEDIDO
                        WHERE D2.D_E_L_E_T_=' ' AND D2.D2_FILIAL=F2.F2_FILIAL AND D2.D2_DOC=F2.F2_DOC AND D2.D2_SERIE=F2.F2_SERIE
                          AND C5.C5_MDCONTR=CN9.CN9_NUMERO)) faturado_nf,
       -- título ligado pelo contrato (E1_MDCONTR) ou pelo pedido da medição (E1_PEDIDO)
       (SELECT ISNULL(SUM(E1.E1_VALOR),0) FROM SE1$(SUF) E1
         WHERE E1.D_E_L_E_T_=' ' AND E1.E1_FILIAL=CN9.CN9_FILIAL AND E1.E1_TIPO NOT LIKE '%-'
           AND (E1.E1_MDCONTR=CN9.CN9_NUMERO
                OR E1.E1_PEDIDO IN (SELECT C5_NUM FROM SC5$(SUF) WHERE D_E_L_E_T_=' ' AND C5_FILIAL=CN9.CN9_FILIAL AND C5_MDCONTR=CN9.CN9_NUMERO))) titulos
  FROM CN9$(SUF) CN9
 WHERE CN9.D_E_L_E_T_ = ' ' AND CN9.CN9_FILIAL = '$(FIL)' AND CN9.CN9_ESPCTR = '2';

PRINT '=== Q12 Retenções nos títulos a receber emitidos no mês da data (conferir com informes dos clientes)';
SELECT COUNT(*) titulos, SUM(E1_VALOR) valor, SUM(E1_ISS) iss, SUM(E1_IRRF) irrf, SUM(E1_PIS) pis,
       SUM(E1_COFINS) cofins, SUM(E1_CSLL) csll, SUM(E1_INSS) inss
  FROM SE1$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND E1_FILIAL = '$(FIL)'
   AND LEFT(E1_EMISSAO,6) = LEFT('$(DATA)',6) AND E1_TIPO NOT LIKE '%-';

PRINT '=== Q14 Notas de saída com TES que NÃO gera financeiro (F4_DUPLIC = N): receita faturada sem contas a receber. Validar se é intencional (remessa, bonificação) ou erro de TES';
SELECT D2.D2_TES tes, RTRIM(F4.F4_TEXTO) texto_tes, COUNT(DISTINCT D2.D2_DOC + D2.D2_SERIE) notas, SUM(D2.D2_TOTAL) valor,
       SUM(CASE WHEN C5.C5_MDCONTR <> '' THEN D2.D2_TOTAL ELSE 0 END) valor_de_contrato
  FROM SD2$(SUF) D2
  JOIN SF4$(SUF) F4 ON F4.D_E_L_E_T_ = ' ' AND F4.F4_CODIGO = D2.D2_TES
  LEFT JOIN SC5$(SUF) C5 ON C5.D_E_L_E_T_ = ' ' AND C5.C5_FILIAL = D2.D2_FILIAL AND C5.C5_NUM = D2.D2_PEDIDO
 WHERE D2.D_E_L_E_T_ = ' ' AND D2.D2_FILIAL = '$(FIL)' AND D2.D2_EMISSAO <= '$(DATA)'
   AND F4.F4_DUPLIC = 'N'
 GROUP BY D2.D2_TES, F4.F4_TEXTO ORDER BY valor DESC;

PRINT '=== Q13 Datas de fechamento (período aberto = risco de lançamento retroativo)';
SELECT RTRIM(X6_VAR) parametro, RTRIM(X6_CONTEUD) valor, LEFT(RTRIM(X6_DESCRIC),60) descricao
  FROM SX6$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND (X6_FIL = '  ' OR X6_FIL = '$(FIL)')
   AND X6_VAR IN ('MV_DATAFIN','MV_DATAFIS','MV_ULMES','MV_DATADE','MV_DATAATE','MV_ALTPED','MV_SPEDURL');
