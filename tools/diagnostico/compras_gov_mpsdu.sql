-- =====================================================================
-- Compras governamentais IBS/CBS 2027 - leitura do Configurador (MPSDU)
-- SOMENTE LEITURA (só SELECT). Rodar uma consulta por vez no MPSDU,
-- primeiro na PRODUÇÃO e depois na HOMOLOGAÇÃO, e exportar cada resultado.
-- Sufixo das tabelas: 010 (grupo 01). Ajuste se o grupo for outro.
-- =====================================================================

-- Q01 Regras de cálculo (F2B) com base, alíquota, perfis e vigência
SELECT F2B_FILIAL, F2B_REGRA, F2B_TRIB, F2B_DESC, F2B_VIGINI, F2B_VIGFIM,
       F2B_RBASE, F2B_RALIQ, F2B_PERFPR, F2B_PERFOP, F2B_PERFPA, F2B_PEROD,
       F2B_CODESC, F2B_RFIN, F2B_STATUS
  FROM F2B010
 WHERE D_E_L_E_T_ = ' '
 ORDER BY F2B_FILIAL, F2B_TRIB, F2B_REGRA, F2B_VIGINI

-- Q02 Regras de alíquota (F28): valor de origem e alíquota fixa
SELECT F28_FILIAL, F28_CODIGO, F28_DESC, F28_VALORI, F28_ALIQ
  FROM F28010
 WHERE D_E_L_E_T_ = ' '
 ORDER BY F28_FILIAL, F28_CODIGO

-- Q03 Regras de base (F27)
SELECT F27_FILIAL, F27_CODIGO, F27_DESC, F27_VALORI
  FROM F27010
 WHERE D_E_L_E_T_ = ' '
 ORDER BY F27_FILIAL, F27_CODIGO

-- Q04 Tributos cadastrados (F2E): códigos de CBS/IBS
SELECT F2E_FILIAL, F2E_TRIB, F2E_DESC, F2E_IDTRIB
  FROM F2E010
 WHERE D_E_L_E_T_ = ' '
 ORDER BY F2E_TRIB

-- Q05 Regras de escrituração (CJ2): CST / cClassTrib usados
SELECT *
  FROM CJ2010
 WHERE D_E_L_E_T_ = ' '

-- Q06 Perfis (cabeçalho e participantes): ver como os perfis de cliente estão montados
SELECT * FROM F20010 WHERE D_E_L_E_T_ = ' '
SELECT * FROM F22010 WHERE D_E_L_E_T_ = ' '

-- Q07 Campo do ente governamental existe no dicionário?
SELECT X3_ARQUIVO, X3_CAMPO, X3_TITULO, X3_DESCRIC, X3_CBOX
  FROM SX3010
 WHERE D_E_L_E_T_ = ' '
   AND (X3_CAMPO LIKE '%ENTGOV%' OR X3_CAMPO LIKE '%REDUT%' OR X3_DESCRIC LIKE '%GOVERN%')

-- Q08 (só se Q07 trouxer AI0_ENTGOV) clientes já marcados como ente governamental
SELECT AI0_FILIAL, AI0_CODCLI, AI0_LOJA, AI0_ENTGOV
  FROM AI0010
 WHERE D_E_L_E_T_ = ' ' AND AI0_ENTGOV <> ' '

-- Q09 Parâmetros da reforma (MV_RTC*, MV_*CBS*, MV_*IBS*)
SELECT X6_FIL, X6_VAR, X6_CONTEUD, X6_DESCRIC
  FROM SX6010
 WHERE D_E_L_E_T_ = ' '
   AND (X6_VAR LIKE 'MV_RTC%' OR X6_VAR LIKE '%CBS%' OR X6_VAR LIKE '%IBS%')
 ORDER BY X6_VAR, X6_FIL
