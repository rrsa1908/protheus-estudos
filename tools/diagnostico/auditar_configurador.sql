/* =====================================================================
   Auditoria do Configurador de Tributos (FISA170) – SOMENTE LEITURA.
   Lista as regras, as fórmulas e os pontos de atenção da configuração.

   sqlcmd -S <servidor> -E -d <banco> -W -s "|" -f 65001 -i auditar_configurador.sql -v SUF=990

   Contém só configuração (regras e fórmulas), nenhum dado de movimento.
   ===================================================================== */
SET NOCOUNT ON;

GO
PRINT '=== C01 Regras de cálculo (F2B): tributo, vigência, base, alíquota, perfis, escrituração e status';
SELECT RTRIM(F2B_REGRA) regra, RTRIM(F2B_TRIB) tributo, LEFT(RTRIM(F2B_DESC),40) descricao,
       F2B_VIGINI vig_ini, F2B_VIGFIM vig_fim, RTRIM(F2B_RBASE) r_base, RTRIM(F2B_RALIQ) r_aliq,
       RTRIM(F2B_PERFPR) p_prod, RTRIM(F2B_PERFOP) p_oper, RTRIM(F2B_PERFPA) p_part, RTRIM(F2B_PEROD) p_orides,
       RTRIM(F2B_CODESC) escrit, RTRIM(F2B_RFIN) r_financ,
       CASE F2B_RND WHEN '1' THEN 'Arredonda' WHEN '2' THEN 'Trunca' ELSE '(padrão)' END arred,
       CASE F2B_STATUS WHEN '1' THEN 'Em teste' WHEN '2' THEN 'Aprovada' ELSE '(vazio)' END status
  FROM F2B$(SUF) WHERE D_E_L_E_T_ = ' ' ORDER BY F2B_TRIB, F2B_REGRA, F2B_VIGINI;

GO
PRINT '=== C02 Regras de BASE (F27) com valor de origem que a TOTVS vai descontinuar (recomendados: 01,02,03,08,09,10,11)';
SELECT RTRIM(F27_CODIGO) regra_base, LEFT(RTRIM(F27_DESC),50) descricao, F27_VALORI valor_origem
  FROM F27$(SUF) WHERE D_E_L_E_T_ = ' ' AND F27_VALORI NOT IN ('01','02','03','08','09','10','11');

GO
PRINT '=== C03 Regras de ALÍQUOTA (F28) com valor de origem que a TOTVS vai descontinuar (recomendados: 04,05,06)';
SELECT RTRIM(F28_CODIGO) regra_aliq, LEFT(RTRIM(F28_DESC),50) descricao, F28_VALORI valor_origem, F28_ALIQ aliquota
  FROM F28$(SUF) WHERE D_E_L_E_T_ = ' ' AND F28_VALORI NOT IN ('04','05','06');

GO
PRINT '=== C04 Regras de cálculo sem regra de escrituração (usarão livro, CST e total da NF da TES)';
SELECT RTRIM(F2B_REGRA) regra, RTRIM(F2B_TRIB) tributo, LEFT(RTRIM(F2B_DESC),50) descricao
  FROM F2B$(SUF) WHERE D_E_L_E_T_ = ' ' AND RTRIM(F2B_CODESC) = '' AND RTRIM(F2B_RAPUR) = '';

GO
PRINT '=== C05 Regras "Em teste" ou sem status (aprovar antes de produção)';
SELECT RTRIM(F2B_REGRA) regra, RTRIM(F2B_TRIB) tributo, F2B_STATUS status
  FROM F2B$(SUF) WHERE D_E_L_E_T_ = ' ' AND F2B_STATUS <> '2';

GO
PRINT '=== C06 Vigências sobrepostas: mesmo tributo e mesmos perfis com períodos que se cruzam (cálculo ambíguo)';
SELECT RTRIM(A.F2B_TRIB) tributo, RTRIM(A.F2B_REGRA) regra_a, RTRIM(B.F2B_REGRA) regra_b,
       A.F2B_VIGINI ini_a, A.F2B_VIGFIM fim_a, B.F2B_VIGINI ini_b, B.F2B_VIGFIM fim_b
  FROM F2B$(SUF) A
  JOIN F2B$(SUF) B ON B.D_E_L_E_T_ = ' ' AND B.F2B_TRIB = A.F2B_TRIB AND B.F2B_ID > A.F2B_ID
                  AND B.F2B_PERFPR = A.F2B_PERFPR AND B.F2B_PERFOP = A.F2B_PERFOP
                  AND B.F2B_PERFPA = A.F2B_PERFPA AND B.F2B_PEROD = A.F2B_PEROD
 WHERE A.D_E_L_E_T_ = ' '
   AND (A.F2B_VIGFIM = '' OR B.F2B_VIGINI <= A.F2B_VIGFIM)
   AND (B.F2B_VIGFIM = '' OR A.F2B_VIGINI <= B.F2B_VIGFIM);

GO
PRINT '=== C07 Fórmulas cadastradas (CIN): tipo, código e fórmula (para revisar a memória de cálculo)';
SELECT RTRIM(CIN_TREGRA) tipo, RTRIM(CIN_CODIGO) codigo, LEFT(RTRIM(CIN_DESCR),45) descricao,
       LEFT(REPLACE(REPLACE(CAST(CAST(CIN_FORMUL AS varbinary(max)) AS varchar(max)), CHAR(13), ' '), CHAR(10), ' '), 200) formula
  FROM CIN$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND RTRIM(CIN_TREGRA) NOT IN ('0','9')   -- 0 e 9 = vocabulário (operandos e índices)
 ORDER BY CIN_TREGRA, CIN_CODIGO;

GO
PRINT '=== C08 Tributos cadastrados (F2E) sem nenhuma regra de cálculo';
SELECT RTRIM(E.F2E_TRIB) tributo, LEFT(RTRIM(E.F2E_DESC),60) descricao
  FROM F2E$(SUF) E
 WHERE E.D_E_L_E_T_ = ' '
   AND NOT EXISTS (SELECT 1 FROM F2B$(SUF) B WHERE B.D_E_L_E_T_ = ' ' AND B.F2B_TRIB = E.F2E_TRIB)
 ORDER BY E.F2E_TRIB;

GO
PRINT '=== C09 RAD: regras de CBS/IBS e vínculo financeiro (F2B_RFIN -> FKK -> FKL). Sem F2B_RFIN = sem RAD';
SELECT RTRIM(B.F2B_REGRA) regra, RTRIM(B.F2B_TRIB) tributo, B.F2B_VIGINI vig_ini, B.F2B_VIGFIM vig_fim,
       RTRIM(B.F2B_RFIN) r_financ,
       CASE WHEN RTRIM(B.F2B_RFIN) = '' THEN '(sem RAD)' WHEN K.FKK_CODIGO IS NULL THEN '!! FKK inexistente' ELSE 'ok' END situacao,
       CASE K.FKK_CART WHEN '1' THEN 'Pagar' WHEN '2' THEN 'Receber' ELSE '' END carteira,
       CASE K.FKK_FATGER WHEN '1' THEN 'Competência' WHEN '2' THEN 'Caixa' ELSE '' END fato_gerador,
       CASE K.FKK_VLNOTA WHEN '1' THEN 'Subtrair' WHEN '2' THEN 'Somar' WHEN '3' THEN 'Sem ação' ELSE '' END vlr_titulo,
       K.FKK_PROVIS provisao, RTRIM(L.FKL_TIPMOV) tp_mov, RTRIM(L.FKL_TIPO) tipo_titulo, J.CJ2_STOTNF stotnf
  FROM F2B$(SUF) B
  LEFT JOIN F2E$(SUF) E ON E.D_E_L_E_T_ = ' ' AND E.F2E_TRIB = B.F2B_TRIB
  LEFT JOIN FKK$(SUF) K ON K.D_E_L_E_T_ = ' ' AND K.FKK_CODIGO = B.F2B_RFIN AND RTRIM(B.F2B_RFIN) <> ''
  LEFT JOIN FKL$(SUF) L ON L.D_E_L_E_T_ = ' ' AND L.FKL_CODIGO = K.FKK_CODFKL
  LEFT JOIN CJ2$(SUF) J ON J.D_E_L_E_T_ = ' ' AND J.CJ2_CODIGO = B.F2B_CODESC
 WHERE B.D_E_L_E_T_ = ' '
   AND (B.F2B_TRIB LIKE '%CBS%' OR B.F2B_TRIB LIKE '%IBS%' OR E.F2E_IDTRIB IN ('000060','000061','000062'))
 ORDER BY B.F2B_TRIB, B.F2B_VIGINI;

GO
PRINT '=== C10 RAD: combinações incoerentes de CJ2_STOTNF x FKK (o sistema não valida)';
SELECT RTRIM(B.F2B_REGRA) regra, RTRIM(B.F2B_TRIB) tributo, J.CJ2_STOTNF stotnf,
       K.FKK_CART cart, K.FKK_FATGER fatger, K.FKK_VLNOTA vlnota,
       CASE
         WHEN K.FKK_FATGER = '1' AND J.CJ2_STOTNF = '6' AND K.FKK_VLNOTA = '2'
              THEN 'CRÍTICO: competência + STOTNF 6 + VLNOTA 2 soma o tributo 2x no título'
         WHEN K.FKK_CART = '1' AND K.FKK_FATGER = '1' AND (J.CJ2_STOTNF <> '5' OR K.FKK_VLNOTA <> '3')
              THEN 'Pagar/competência: esperado STOTNF 5 e VLNOTA 3 (Sem ação)'
         WHEN K.FKK_CART = '1' AND K.FKK_FATGER = '2' AND (J.CJ2_STOTNF <> '6' OR K.FKK_VLNOTA <> '1')
              THEN 'Pagar/caixa: esperado STOTNF 6 e VLNOTA 1 (Subtrair)'
         WHEN K.FKK_CART = '2' AND J.CJ2_STOTNF <> '6'
              THEN 'Receber: esperado STOTNF 6'
         WHEN K.FKK_CART = '2' AND K.FKK_FATGER = '1' AND K.FKK_VLNOTA <> '3'
              THEN 'Receber/competência: esperado VLNOTA 3 (Sem ação)'
         WHEN K.FKK_CART = '2' AND K.FKK_FATGER = '2' AND K.FKK_VLNOTA <> '1'
              THEN 'Receber/caixa: esperado VLNOTA 1 (Subtrair)'
       END alerta
  FROM F2B$(SUF) B
  JOIN FKK$(SUF) K ON K.D_E_L_E_T_ = ' ' AND K.FKK_CODIGO = B.F2B_RFIN
  LEFT JOIN CJ2$(SUF) J ON J.D_E_L_E_T_ = ' ' AND J.CJ2_CODIGO = B.F2B_CODESC
 WHERE B.D_E_L_E_T_ = ' ' AND RTRIM(B.F2B_RFIN) <> ''
   AND (   (K.FKK_FATGER = '1' AND J.CJ2_STOTNF = '6' AND K.FKK_VLNOTA = '2')
        OR (K.FKK_CART = '1' AND K.FKK_FATGER = '1' AND (ISNULL(J.CJ2_STOTNF,'') <> '5' OR K.FKK_VLNOTA <> '3'))
        OR (K.FKK_CART = '1' AND K.FKK_FATGER = '2' AND (ISNULL(J.CJ2_STOTNF,'') <> '6' OR K.FKK_VLNOTA <> '1'))
        OR (K.FKK_CART = '2' AND ISNULL(J.CJ2_STOTNF,'') <> '6')
        OR (K.FKK_CART = '2' AND K.FKK_FATGER = '1' AND K.FKK_VLNOTA <> '3')
        OR (K.FKK_CART = '2' AND K.FKK_FATGER = '2' AND K.FKK_VLNOTA <> '1'));

GO
PRINT '=== C11 Desligamento de PIS/COFINS em 2027: MV_DESPICO (cálculo pela TES) e regras do Configurador ainda vigentes depois de 31/12/2026';
SELECT RTRIM(X6_FIL) filial, X6_VAR parametro, RTRIM(X6_CONTEUD) conteudo
  FROM SX6$(SUF) WHERE D_E_L_E_T_ = ' ' AND X6_VAR = 'MV_DESPICO';
SELECT RTRIM(F2B_REGRA) regra, RTRIM(F2B_TRIB) tributo, F2B_VIGINI vig_ini,
       CASE WHEN F2B_VIGFIM = '' THEN '(sem data final)' ELSE F2B_VIGFIM END vig_fim
  FROM F2B$(SUF)
 WHERE D_E_L_E_T_ = ' '
   AND (F2B_TRIB IN ('PIS','COF','COFINS','PISRET','COFRET') OR F2B_TRIB LIKE 'PIS%' OR F2B_TRIB LIKE 'COF%')
   AND (F2B_VIGFIM = '' OR F2B_VIGFIM > '20261231')
 ORDER BY F2B_TRIB, F2B_REGRA;

GO
PRINT '=== C12 Fórmulas que usam VAL:/BAS:/ALQ: de regras de PIS/COFINS (ficam com zero quando PIS/COFINS sai de vigência)';
SELECT RTRIM(C.CIN_TREGRA) tipo, RTRIM(C.CIN_CODIGO) formula, LEFT(RTRIM(C.CIN_DESCR),40) descricao,
       RTRIM(B.F2B_REGRA) regra_pis_cofins,
       LEFT(REPLACE(REPLACE(CAST(CAST(C.CIN_FORMUL AS varbinary(max)) AS varchar(max)), CHAR(13), ' '), CHAR(10), ' '), 200) texto
  FROM CIN$(SUF) C
  JOIN F2B$(SUF) B ON B.D_E_L_E_T_ = ' '
       AND (B.F2B_TRIB LIKE 'PIS%' OR B.F2B_TRIB LIKE 'COF%')
       AND (   CAST(CAST(C.CIN_FORMUL AS varbinary(max)) AS varchar(max)) LIKE '%VAL:' + RTRIM(B.F2B_REGRA) + '%'
            OR CAST(CAST(C.CIN_FORMUL AS varbinary(max)) AS varchar(max)) LIKE '%BAS:' + RTRIM(B.F2B_REGRA) + '%'
            OR CAST(CAST(C.CIN_FORMUL AS varbinary(max)) AS varchar(max)) LIKE '%ALQ:' + RTRIM(B.F2B_REGRA) + '%')
 WHERE C.D_E_L_E_T_ = ' ' AND RTRIM(C.CIN_TREGRA) NOT IN ('0','9')
   AND RTRIM(C.CIN_CODIGO) NOT LIKE '%:' + RTRIM(B.F2B_REGRA)   -- ignora as fórmulas da própria regra (ISE:/OUT:)
 ORDER BY C.CIN_CODIGO;
GO