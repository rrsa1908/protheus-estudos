/* =====================================================================
   Validação de qualidade e integridade dos dados de uma base Protheus (MSSQL)
   Uso: depois de cada carga (ensaios e virada) ou no diagnóstico de uma
   revitalização.

   SOMENTE LEITURA: só SELECT.

   sqlcmd -S <servidor> -E -d <banco> -W -s "|" -f 65001 -i validar_carga.sql -v SUF=990 FIL=01

     SUF = sufixo das tabelas da empresa (990 = grupo 99)
     FIL = filial (para tabelas exclusivas; tabelas compartilhadas usam filial em branco)

   Cada bloco Vnn diz o que é problema. Resultado vazio = OK.
   O resultado contém dados da base: não salvar em repositório nem em
   documento de estudo. Entregar só ao dono dos dados.
   ===================================================================== */
SET NOCOUNT ON;
-- Cada verificação é um lote (GO): se uma tabela ainda não existir fisicamente
-- (o Protheus cria no primeiro uso), só aquele bloco acusa 'Nome de objeto inválido'.

GO
PRINT '=== V01 Clientes com o mesmo CNPJ/CPF (duplicidade cadastral)';
SELECT A1_CGC cnpj_cpf, COUNT(*) qtde, MIN(A1_COD + '/' + A1_LOJA) primeiro, MAX(A1_COD + '/' + A1_LOJA) ultimo
  FROM SA1$(SUF) WHERE D_E_L_E_T_ = ' ' AND A1_CGC <> '' AND A1_MSBLQL <> '1'
 GROUP BY A1_CGC HAVING COUNT(*) > 1 ORDER BY qtde DESC;

GO
PRINT '=== V02 Fornecedores com o mesmo CNPJ/CPF';
SELECT A2_CGC cnpj_cpf, COUNT(*) qtde, MIN(A2_COD + '/' + A2_LOJA) primeiro, MAX(A2_COD + '/' + A2_LOJA) ultimo
  FROM SA2$(SUF) WHERE D_E_L_E_T_ = ' ' AND A2_CGC <> '' AND A2_MSBLQL <> '1'
 GROUP BY A2_CGC HAVING COUNT(*) > 1 ORDER BY qtde DESC;

GO
PRINT '=== V03 Clientes com CNPJ/CPF ausente ou com formato inválido (PJ = 14 dígitos, PF = 11; exportação dispensada)';
SELECT A1_COD codigo, A1_LOJA loja, A1_PESSOA pessoa, A1_TIPO tipo, A1_CGC cnpj_cpf
  FROM SA1$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND A1_MSBLQL <> '1' AND A1_TIPO <> 'X'
   AND (A1_CGC = '' OR A1_CGC LIKE '%[^0-9]%'
        OR (A1_PESSOA = 'J' AND LEN(A1_CGC) <> 14) OR (A1_PESSOA = 'F' AND LEN(A1_CGC) <> 11)
        OR A1_CGC IN ('00000000000','11111111111','00000000000000','11111111111111'));

GO
PRINT '=== V04 Fornecedores com CNPJ/CPF ausente ou com formato inválido (exportação dispensada)';
SELECT A2_COD codigo, A2_LOJA loja, A2_TIPO tipo, A2_CGC cnpj_cpf
  FROM SA2$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND A2_MSBLQL <> '1' AND A2_TIPO <> 'X'
   AND (A2_CGC = '' OR A2_CGC LIKE '%[^0-9]%'
        OR (A2_TIPO = 'J' AND LEN(A2_CGC) <> 14) OR (A2_TIPO = 'F' AND LEN(A2_CGC) <> 11));

GO
PRINT '=== V05 Clientes sem dados obrigatórios para documento fiscal (UF, município IBGE, CEP, endereço) ou sem e-mail';
SELECT A1_COD codigo, A1_LOJA loja,
       CASE WHEN A1_EST = '' THEN 'sem UF ' ELSE '' END
     + CASE WHEN A1_COD_MUN = '' AND A1_EST <> 'EX' THEN 'sem municipio ' ELSE '' END
     + CASE WHEN A1_CEP = '' AND A1_EST <> 'EX' THEN 'sem CEP ' ELSE '' END
     + CASE WHEN A1_END = '' THEN 'sem endereco ' ELSE '' END
     + CASE WHEN A1_EMAIL = '' THEN 'sem e-mail' ELSE '' END pendencias
  FROM SA1$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND A1_MSBLQL <> '1'
   AND (A1_EST = '' OR (A1_COD_MUN = '' AND A1_EST <> 'EX') OR (A1_CEP = '' AND A1_EST <> 'EX') OR A1_END = '' OR A1_EMAIL = '');

GO
PRINT '=== V06 Clientes e fornecedores com código de município que não existe na tabela de municípios (CC2)';
SELECT 'Cliente' cadastro, A1_COD codigo, A1_LOJA loja, A1_EST uf, A1_COD_MUN municipio
  FROM SA1$(SUF) A
 WHERE A.D_E_L_E_T_ = ' ' AND A.A1_COD_MUN <> '' AND A.A1_EST <> 'EX'
   AND NOT EXISTS (SELECT 1 FROM CC2$(SUF) C WHERE C.D_E_L_E_T_ = ' ' AND C.CC2_EST = A.A1_EST AND C.CC2_CODMUN = A.A1_COD_MUN)
UNION ALL
SELECT 'Fornecedor', A2_COD, A2_LOJA, A2_EST, A2_COD_MUN
  FROM SA2$(SUF) A
 WHERE A.D_E_L_E_T_ = ' ' AND A.A2_COD_MUN <> '' AND A.A2_EST <> 'EX'
   AND NOT EXISTS (SELECT 1 FROM CC2$(SUF) C WHERE C.D_E_L_E_T_ = ' ' AND C.CC2_EST = A.A2_EST AND C.CC2_CODMUN = A.A2_COD_MUN);

GO
PRINT '=== V07 Produtos/serviços sem NCM e sem código de serviço do ISS (não emitem NF-e nem NFS-e corretamente)';
SELECT B1_COD codigo, B1_TIPO tipo, LEFT(B1_DESC,40) descricao
  FROM SB1$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND B1_MSBLQL <> '1' AND B1_POSIPI = '' AND B1_CODISS = '';

GO
PRINT '=== V08 Contas contábeis informadas em cadastros que não existem no plano de contas (CT1)';
SELECT 'Cliente A1_CONTA' origem, A1_CONTA conta, COUNT(*) registros FROM SA1$(SUF) X
 WHERE X.D_E_L_E_T_ = ' ' AND X.A1_CONTA <> '' AND NOT EXISTS (SELECT 1 FROM CT1$(SUF) C WHERE C.D_E_L_E_T_ = ' ' AND C.CT1_CONTA = X.A1_CONTA) GROUP BY A1_CONTA
UNION ALL
SELECT 'Fornecedor A2_CONTA', A2_CONTA, COUNT(*) FROM SA2$(SUF) X
 WHERE X.D_E_L_E_T_ = ' ' AND X.A2_CONTA <> '' AND NOT EXISTS (SELECT 1 FROM CT1$(SUF) C WHERE C.D_E_L_E_T_ = ' ' AND C.CT1_CONTA = X.A2_CONTA) GROUP BY A2_CONTA
UNION ALL
SELECT 'Produto B1_CONTA', B1_CONTA, COUNT(*) FROM SB1$(SUF) X
 WHERE X.D_E_L_E_T_ = ' ' AND X.B1_CONTA <> '' AND NOT EXISTS (SELECT 1 FROM CT1$(SUF) C WHERE C.D_E_L_E_T_ = ' ' AND C.CT1_CONTA = X.B1_CONTA) GROUP BY B1_CONTA
UNION ALL
SELECT 'Ativo N3_CCONTAB', N3_CCONTAB, COUNT(*) FROM SN3$(SUF) X
 WHERE X.D_E_L_E_T_ = ' ' AND X.N3_CCONTAB <> '' AND NOT EXISTS (SELECT 1 FROM CT1$(SUF) C WHERE C.D_E_L_E_T_ = ' ' AND C.CT1_CONTA = X.N3_CCONTAB) GROUP BY N3_CCONTAB
UNION ALL
SELECT 'Ativo N3_CDEPREC', N3_CDEPREC, COUNT(*) FROM SN3$(SUF) X
 WHERE X.D_E_L_E_T_ = ' ' AND X.N3_CDEPREC <> '' AND NOT EXISTS (SELECT 1 FROM CT1$(SUF) C WHERE C.D_E_L_E_T_ = ' ' AND C.CT1_CONTA = X.N3_CDEPREC) GROUP BY N3_CDEPREC
UNION ALL
SELECT 'Ativo N3_CCDEPR', N3_CCDEPR, COUNT(*) FROM SN3$(SUF) X
 WHERE X.D_E_L_E_T_ = ' ' AND X.N3_CCDEPR <> '' AND NOT EXISTS (SELECT 1 FROM CT1$(SUF) C WHERE C.D_E_L_E_T_ = ' ' AND C.CT1_CONTA = X.N3_CCDEPR) GROUP BY N3_CCDEPR
ORDER BY 1, 2;

GO
PRINT '=== V08b Naturezas financeiras com conta contábil que não existe no CT1';
SELECT ED_CODIGO natureza, ED_CONTA conta FROM SED$(SUF) X
 WHERE X.D_E_L_E_T_ = ' ' AND X.ED_CONTA <> '' AND NOT EXISTS (SELECT 1 FROM CT1$(SUF) C WHERE C.D_E_L_E_T_ = ' ' AND C.CT1_CONTA = X.ED_CONTA);

GO
PRINT '=== V09 Plano de contas: conta com conta superior inexistente, e conta analítica bloqueada usada em cadastro';
SELECT C.CT1_CONTA conta, C.CT1_CTASUP superior_inexistente
  FROM CT1$(SUF) C
 WHERE C.D_E_L_E_T_ = ' ' AND C.CT1_CTASUP <> ''
   AND NOT EXISTS (SELECT 1 FROM CT1$(SUF) S WHERE S.D_E_L_E_T_ = ' ' AND S.CT1_CONTA = C.CT1_CTASUP);

GO
PRINT '=== V10 Centros de custo usados em títulos e no ativo que não existem (CTT)';
SELECT 'Receber E1_CCUSTO' origem, E1_CCUSTO ccusto, COUNT(*) registros FROM SE1$(SUF) X
 WHERE X.D_E_L_E_T_ = ' ' AND X.E1_CCUSTO <> '' AND NOT EXISTS (SELECT 1 FROM CTT$(SUF) C WHERE C.D_E_L_E_T_ = ' ' AND C.CTT_CUSTO = X.E1_CCUSTO) GROUP BY E1_CCUSTO
UNION ALL
SELECT 'Pagar E2_CCUSTO', E2_CCUSTO, COUNT(*) FROM SE2$(SUF) X
 WHERE X.D_E_L_E_T_ = ' ' AND X.E2_CCUSTO <> '' AND NOT EXISTS (SELECT 1 FROM CTT$(SUF) C WHERE C.D_E_L_E_T_ = ' ' AND C.CTT_CUSTO = X.E2_CCUSTO) GROUP BY E2_CCUSTO
UNION ALL
SELECT 'Ativo N3_CUSTBEM', N3_CUSTBEM, COUNT(*) FROM SN3$(SUF) X
 WHERE X.D_E_L_E_T_ = ' ' AND X.N3_CUSTBEM <> '' AND NOT EXISTS (SELECT 1 FROM CTT$(SUF) C WHERE C.D_E_L_E_T_ = ' ' AND C.CTT_CUSTO = X.N3_CUSTBEM) GROUP BY N3_CUSTBEM;

GO
PRINT '=== V11 Títulos órfãos: a receber sem cliente, a pagar sem fornecedor, natureza inexistente';
SELECT 'Receber sem cliente' problema, COUNT(*) qtde, SUM(E1_SALDO) saldo FROM SE1$(SUF) E
 WHERE E.D_E_L_E_T_ = ' ' AND NOT EXISTS (SELECT 1 FROM SA1$(SUF) A WHERE A.D_E_L_E_T_ = ' ' AND A.A1_COD = E.E1_CLIENTE AND A.A1_LOJA = E.E1_LOJA)
UNION ALL
SELECT 'Pagar sem fornecedor', COUNT(*), SUM(E2_SALDO) FROM SE2$(SUF) E
 WHERE E.D_E_L_E_T_ = ' ' AND NOT EXISTS (SELECT 1 FROM SA2$(SUF) A WHERE A.D_E_L_E_T_ = ' ' AND A.A2_COD = E.E2_FORNECE AND A.A2_LOJA = E.E2_LOJA);

GO
PRINT '=== V11b Títulos com natureza financeira inexistente (SED)';
SELECT 'Receber com natureza inexistente' problema, COUNT(*), SUM(E1_SALDO) FROM SE1$(SUF) E
 WHERE E.D_E_L_E_T_ = ' ' AND E.E1_NATUREZ <> '' AND NOT EXISTS (SELECT 1 FROM SED$(SUF) N WHERE N.D_E_L_E_T_ = ' ' AND N.ED_CODIGO = E.E1_NATUREZ)
UNION ALL
SELECT 'Pagar com natureza inexistente', COUNT(*), SUM(E2_SALDO) FROM SE2$(SUF) E
 WHERE E.D_E_L_E_T_ = ' ' AND E.E2_NATUREZ <> '' AND NOT EXISTS (SELECT 1 FROM SED$(SUF) N WHERE N.D_E_L_E_T_ = ' ' AND N.ED_CODIGO = E.E2_NATUREZ);

GO
PRINT '=== V12 Totais em aberto por tipo de título (comparar com o relatório de posição do sistema legado na data de corte)';
SELECT 'Receber' carteira, E1_TIPO tipo, COUNT(*) qtde, SUM(E1_SALDO) saldo FROM SE1$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND E1_FILIAL = '$(FIL)' AND E1_SALDO > 0 GROUP BY E1_TIPO
UNION ALL
SELECT 'Pagar', E2_TIPO, COUNT(*), SUM(E2_SALDO) FROM SE2$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND E2_FILIAL = '$(FIL)' AND E2_SALDO > 0 GROUP BY E2_TIPO
ORDER BY 1, 2;

GO
PRINT '=== V13 Ativo: contagem e valores por conta contábil (comparar com o razão do imobilizado e o legado)';
SELECT N3_CCONTAB conta_bem, COUNT(*) itens, SUM(N3_VORIG1) valor_original, SUM(N3_VRDACM1) depreciacao_acumulada
  FROM SN3$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND N3_FILIAL = '$(FIL)' AND N3_BAIXA = '0'
 GROUP BY N3_CCONTAB ORDER BY N3_CCONTAB;

GO
PRINT '=== V14 TES de saída que calculam ISS mas NÃO geram financeiro (serviço faturado sem título): conferir se é intencional';
SELECT F4_CODIGO tes, RTRIM(F4_TEXTO) texto, F4_DUPLIC gera_dupl, F4_ISS iss, F4_ESTOQUE estoque
  FROM SF4$(SUF)
 WHERE D_E_L_E_T_ = ' ' AND F4_TIPO = 'S' AND F4_ISS = 'S' AND F4_DUPLIC = 'N' AND F4_MSBLQL <> '1';

GO
PRINT '=== V15 Volume por cadastro (para conferir a contagem com o arquivo de origem)';
SELECT 'SA1 clientes' cadastro, COUNT(*) ativos FROM SA1$(SUF) WHERE D_E_L_E_T_ = ' ' AND A1_MSBLQL <> '1'
UNION ALL SELECT 'SA2 fornecedores', COUNT(*) FROM SA2$(SUF) WHERE D_E_L_E_T_ = ' ' AND A2_MSBLQL <> '1'
UNION ALL SELECT 'SB1 produtos/servicos', COUNT(*) FROM SB1$(SUF) WHERE D_E_L_E_T_ = ' ' AND B1_MSBLQL <> '1'
UNION ALL SELECT 'CT1 plano de contas', COUNT(*) FROM CT1$(SUF) WHERE D_E_L_E_T_ = ' '
UNION ALL SELECT 'CTT centros de custo', COUNT(*) FROM CTT$(SUF) WHERE D_E_L_E_T_ = ' '
UNION ALL SELECT 'SN1 bens', COUNT(*) FROM SN1$(SUF) WHERE D_E_L_E_T_ = ' '
UNION ALL SELECT 'CN9 contratos', COUNT(*) FROM CN9$(SUF) WHERE D_E_L_E_T_ = ' ';

GO
PRINT '=== V15b Volume de naturezas financeiras (SED)';
SELECT 'SED naturezas' cadastro, COUNT(*) registros FROM SED$(SUF) WHERE D_E_L_E_T_ = ' ';

GO
