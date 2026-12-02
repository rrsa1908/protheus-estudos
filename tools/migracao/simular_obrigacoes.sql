/* =====================================================================
   Simulação de PRONTIDÃO para integrações e obrigações fiscais
   (empresa de serviços). Mede, nos cadastros e configurações, se os campos
   que cada documento ou obrigação exige estão preenchidos ANTES da primeira
   emissão ou entrega.

   Não transmite nada nem gera arquivo: é a "simulação seca". A simulação
   real (gerar SPED/Reinf e validar no PVA ou no ambiente de testes do
   governo) vem depois, em homologação.

   SOMENTE LEITURA: só SELECT.
   sqlcmd -S <servidor> -E -d <banco> -W -s "|" -f 65001 -i simular_obrigacoes.sql -v SUF=990

   Saída: obrigacao | registro/uso | verificacao | base (total avaliado) | pendentes | % pronto
   O resultado contém contagens da base: não salvar em repositório.
   ===================================================================== */
SET NOCOUNT ON;

GO
PRINT '=== S01 NF-e / NFS-e: dados do DESTINATÁRIO (clientes ativos)';
WITH C AS (SELECT * FROM SA1$(SUF) WHERE D_E_L_E_T_ = ' ' AND A1_MSBLQL <> '1' AND A1_EST <> 'EX')
SELECT 'NF-e/NFS-e' obrigacao, 'Destinatário' uso, v.verificacao, COUNT(*) base, SUM(v.pend) pendentes,
       CAST(100.0 * (COUNT(*) - SUM(v.pend)) / NULLIF(COUNT(*),0) AS decimal(5,1)) pct_pronto
  FROM C CROSS APPLY (VALUES
       ('Endereço (A1_END)',                       CASE WHEN A1_END = '' THEN 1 ELSE 0 END),
       ('Bairro (A1_BAIRRO)',                      CASE WHEN A1_BAIRRO = '' THEN 1 ELSE 0 END),
       ('Município IBGE (A1_COD_MUN)',             CASE WHEN A1_COD_MUN = '' THEN 1 ELSE 0 END),
       ('CEP (A1_CEP)',                            CASE WHEN A1_CEP = '' THEN 1 ELSE 0 END),
       ('País Bacen (A1_CODPAIS)',                 CASE WHEN A1_CODPAIS = '' THEN 1 ELSE 0 END),
       ('E-mail para envio do XML/PDF (A1_EMAIL)', CASE WHEN A1_EMAIL = '' THEN 1 ELSE 0 END),
       ('Contribuinte do ICMS definido (A1_CONTRIB)', CASE WHEN A1_CONTRIB = '' THEN 1 ELSE 0 END),
       ('IE quando contribuinte (A1_INSCR)',       CASE WHEN A1_CONTRIB = '1' AND A1_INSCR = '' THEN 1 ELSE 0 END)
  ) v(verificacao, pend)
 GROUP BY v.verificacao;

GO
PRINT '=== S02 NFS-e: dados do SERVIÇO (produtos com código de serviço do ISS)';
WITH S AS (SELECT B1.*, ISNULL(B5.B5_NBS,'') NBS FROM SB1$(SUF) B1
             LEFT JOIN SB5$(SUF) B5 ON B5.D_E_L_E_T_ = ' ' AND B5.B5_FILIAL = B1.B1_FILIAL AND B5.B5_COD = B1.B1_COD
            WHERE B1.D_E_L_E_T_ = ' ' AND B1.B1_MSBLQL <> '1' AND B1.B1_CODISS <> '')
SELECT 'NFS-e' obrigacao, 'Serviço' uso, v.verificacao, COUNT(*) base, SUM(v.pend) pendentes,
       CAST(100.0 * (COUNT(*) - SUM(v.pend)) / NULLIF(COUNT(*),0) AS decimal(5,1)) pct_pronto
  FROM S CROSS APPLY (VALUES
       ('Código de tributação municipal (B1_TRIBMUN)', CASE WHEN B1_TRIBMUN = '' THEN 1 ELSE 0 END),
       ('Alíquota do ISS (B1_ALIQISS)',               CASE WHEN B1_ALIQISS = 0 THEN 1 ELSE 0 END),
       ('NBS – NFS-e nacional e reforma (B5_NBS)',    CASE WHEN NBS = '' THEN 1 ELSE 0 END)
  ) v(verificacao, pend)
 GROUP BY v.verificacao;

GO
PRINT '=== S03 SPED Fiscal / EFD-Contribuições: registro 0150 (participantes: clientes + fornecedores ativos)';
WITH P AS (
  SELECT A1_NOME nome, A1_CGC doc, A1_EST uf, A1_COD_MUN mun, A1_END ender, A1_CODPAIS pais FROM SA1$(SUF) WHERE D_E_L_E_T_ = ' ' AND A1_MSBLQL <> '1'
  UNION ALL
  SELECT A2_NOME, A2_CGC, A2_EST, A2_COD_MUN, A2_END, A2_CODPAIS FROM SA2$(SUF) WHERE D_E_L_E_T_ = ' ' AND A2_MSBLQL <> '1')
SELECT 'SPED/EFD' obrigacao, '0150 Participantes' uso, v.verificacao, COUNT(*) base, SUM(v.pend) pendentes,
       CAST(100.0 * (COUNT(*) - SUM(v.pend)) / NULLIF(COUNT(*),0) AS decimal(5,1)) pct_pronto
  FROM P CROSS APPLY (VALUES
       ('Nome',                           CASE WHEN nome = '' THEN 1 ELSE 0 END),
       ('CNPJ/CPF (exceto exterior)',     CASE WHEN doc = '' AND uf <> 'EX' THEN 1 ELSE 0 END),
       ('Código do país Bacen',           CASE WHEN pais = '' THEN 1 ELSE 0 END),
       ('Município IBGE (exceto exterior)', CASE WHEN mun = '' AND uf <> 'EX' THEN 1 ELSE 0 END),
       ('Endereço',                       CASE WHEN ender = '' THEN 1 ELSE 0 END)
  ) v(verificacao, pend)
 GROUP BY v.verificacao;

GO
PRINT '=== S04 SPED Fiscal / EFD-Contribuições: registro 0200 (itens: produtos ativos)';
WITH I AS (SELECT * FROM SB1$(SUF) WHERE D_E_L_E_T_ = ' ' AND B1_MSBLQL <> '1')
SELECT 'SPED/EFD' obrigacao, '0200 Itens' uso, v.verificacao, COUNT(*) base, SUM(v.pend) pendentes,
       CAST(100.0 * (COUNT(*) - SUM(v.pend)) / NULLIF(COUNT(*),0) AS decimal(5,1)) pct_pronto
  FROM I CROSS APPLY (VALUES
       ('Descrição (B1_DESC)',                         CASE WHEN B1_DESC = '' THEN 1 ELSE 0 END),
       ('Unidade (B1_UM)',                             CASE WHEN B1_UM = '' THEN 1 ELSE 0 END),
       ('Tipo do item (B1_TIPO)',                      CASE WHEN B1_TIPO = '' THEN 1 ELSE 0 END),
       ('NCM se mercadoria (B1_POSIPI)',               CASE WHEN B1_CODISS = '' AND B1_POSIPI = '' THEN 1 ELSE 0 END),
       ('Código LC 116 se serviço (B1_CODISS)',        CASE WHEN B1_POSIPI = '' AND B1_CODISS = '' THEN 1 ELSE 0 END),
       ('Conta contábil (B1_CONTA)',                   CASE WHEN B1_CONTA = '' THEN 1 ELSE 0 END)
  ) v(verificacao, pend)
 GROUP BY v.verificacao;

GO
PRINT '=== S05 EFD-Contribuições: TES de SAÍDA ativas (CST e natureza da receita)';
WITH T AS (SELECT * FROM SF4$(SUF) WHERE D_E_L_E_T_ = ' ' AND F4_TIPO = 'S' AND F4_MSBLQL <> '1')
SELECT 'EFD-Contribuições' obrigacao, 'TES saída' uso, v.verificacao, COUNT(*) base, SUM(v.pend) pendentes,
       CAST(100.0 * (COUNT(*) - SUM(v.pend)) / NULLIF(COUNT(*),0) AS decimal(5,1)) pct_pronto
  FROM T CROSS APPLY (VALUES
       ('CST PIS (F4_CSTPIS)',                                   CASE WHEN F4_CSTPIS = '' THEN 1 ELSE 0 END),
       ('CST COFINS (F4_CSTCOF)',                                CASE WHEN F4_CSTCOF = '' THEN 1 ELSE 0 END),
       ('Natureza da receita p/ CST 04 a 09 (F4_GRPNATR)',       CASE WHEN F4_CSTPIS IN ('04','05','06','07','08','09') AND F4_GRPNATR = '' THEN 1 ELSE 0 END),
       ('Situação tributária do ISS se calcula ISS (F4_CSTISS)', CASE WHEN F4_ISS = 'S' AND F4_CSTISS = '' THEN 1 ELSE 0 END),
       ('Gera financeiro se calcula ISS (F4_DUPLIC)',            CASE WHEN F4_ISS = 'S' AND F4_DUPLIC = 'N' THEN 1 ELSE 0 END)
  ) v(verificacao, pend)
 GROUP BY v.verificacao;

GO
PRINT '=== S06 EFD-Reinf R-2010/R-2020: serviços com INSS sem classificação do tipo de serviço (tabela 06 da Reinf)';
WITH S AS (SELECT B1.B1_COD, ISNULL(F2.F2Q_TPSERV,'') tp_f2q, ISNULL(B5.B5_TPESOC,'') tp_b5
             FROM SB1$(SUF) B1
             LEFT JOIN F2Q$(SUF) F2 ON F2.D_E_L_E_T_ = ' ' AND F2.F2Q_FILIAL = B1.B1_FILIAL AND F2.F2Q_PRODUT = B1.B1_COD
             LEFT JOIN SB5$(SUF) B5 ON B5.D_E_L_E_T_ = ' ' AND B5.B5_FILIAL = B1.B1_FILIAL AND B5.B5_COD = B1.B1_COD
            WHERE B1.D_E_L_E_T_ = ' ' AND B1.B1_MSBLQL <> '1' AND B1.B1_INSS = 'S')
SELECT 'EFD-Reinf' obrigacao, 'R-2010/R-2020' uso, 'Tipo de serviço (F2Q_TPSERV ou B5_TPESOC)' verificacao,
       COUNT(*) base, SUM(CASE WHEN tp_f2q = '' AND tp_b5 = '' THEN 1 ELSE 0 END) pendentes,
       CAST(100.0 * SUM(CASE WHEN tp_f2q = '' AND tp_b5 = '' THEN 0 ELSE 1 END) / NULLIF(COUNT(*),0) AS decimal(5,1)) pct_pronto
  FROM S;

GO
PRINT '=== S07 EFD-Reinf série R-4000: naturezas financeiras com retenção (IR/PIS/COFINS/CSLL) sem natureza de rendimento';
WITH N AS (SELECT * FROM SED$(SUF) WHERE D_E_L_E_T_ = ' ' AND ED_TIPO = '2'
            AND (ED_CALCIRF = 'S' OR ED_CALCPIS = 'S' OR ED_CALCCOF = 'S' OR ED_CALCCSL = 'S'))
SELECT 'EFD-Reinf' obrigacao, 'R-4010/R-4020' uso, 'Natureza de rendimento (ED_NATREN)' verificacao,
       COUNT(*) base, SUM(CASE WHEN ED_NATREN = '' THEN 1 ELSE 0 END) pendentes,
       CAST(100.0 * SUM(CASE WHEN ED_NATREN = '' THEN 0 ELSE 1 END) / NULLIF(COUNT(*),0) AS decimal(5,1)) pct_pronto
  FROM N;

GO
PRINT '=== S08 ECD: plano de contas (contas analíticas)';
WITH A AS (SELECT C.*, CASE WHEN EXISTS (SELECT 1 FROM CVD$(SUF) R WHERE R.D_E_L_E_T_ = ' ' AND R.CVD_CONTA = C.CT1_CONTA) THEN 1 ELSE 0 END tem_ref
             FROM CT1$(SUF) C WHERE C.D_E_L_E_T_ = ' ' AND C.CT1_CLASSE = '2')
SELECT 'ECD' obrigacao, 'I050/I051 Plano de contas' uso, v.verificacao, COUNT(*) base, SUM(v.pend) pendentes,
       CAST(100.0 * (COUNT(*) - SUM(v.pend)) / NULLIF(COUNT(*),0) AS decimal(5,1)) pct_pronto
  FROM A CROSS APPLY (VALUES
       ('Natureza da conta SPED (CT1_NTSPED)',     CASE WHEN CT1_NTSPED = '' THEN 1 ELSE 0 END),
       ('Conta referencial vinculada (CVD)',      CASE WHEN tem_ref = 0 THEN 1 ELSE 0 END),
       ('Conta superior (CT1_CTASUP)',            CASE WHEN CT1_CTASUP = '' THEN 1 ELSE 0 END)
  ) v(verificacao, pend)
 GROUP BY v.verificacao;

GO
PRINT '=== S09 Reforma tributária (CBS/IBS): tributos cadastrados no Configurador e parâmetro de ativação';
SELECT 'Reforma' obrigacao, 'Configurador' uso, 'Tributos CBS/IBS cadastrados (F2E)' verificacao,
       (SELECT COUNT(*) FROM F2E$(SUF) WHERE D_E_L_E_T_ = ' ' AND (F2E_TRIB LIKE '%CBS%' OR F2E_TRIB LIKE '%IBS%')) qtde,
       (SELECT TOP 1 RTRIM(X6_CONTEUD) FROM SX6$(SUF) WHERE D_E_L_E_T_ = ' ' AND X6_VAR = 'MV_RTC55') mv_rtc55;

GO
PRINT '=== S10 Infraestrutura de transmissão (TSS e TAF)';
SELECT RTRIM(X6_VAR) parametro, RTRIM(X6_CONTEUD) valor,
       CASE X6_VAR WHEN 'MV_SPEDURL' THEN 'URL do TSS: vazio = nada transmite (NF-e, NFS-e, eventos)'
                   WHEN 'MV_INTTAF'  THEN 'Integração nativa ERP->TAF'
                   WHEN 'MV_TAFAMBR' THEN 'Ambiente Reinf (1=produção, 2=testes)'
                   WHEN 'MV_TAFAMBE' THEN 'Ambiente eSocial (1=produção, 2=testes)'
                   WHEN 'MV_ESTADO'  THEN 'UF da empresa' END significado
  FROM SX6$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND X6_FIL = '  ' AND X6_VAR IN ('MV_SPEDURL','MV_INTTAF','MV_TAFAMBR','MV_TAFAMBE','MV_ESTADO');
GO
