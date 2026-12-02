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
