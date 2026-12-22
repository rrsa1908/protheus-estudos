-- Lista dos cadastros (SA1 + AI0) dos CNPJs da planilha de clientes públicos 2027 - SOMENTE LEITURA
-- Rodar no MPSDU da HMG (tabelas sufixo 010). Os CNPJs vêm da planilha do cliente (fora do git).
SELECT A1_FILIAL, A1_COD, A1_LOJA, A1_CGC, A1_NOME, A1_MUN, A1_EST, A1_MSBLQL,
       AI0.AI0_ENTGOV
  FROM SA1010 SA1
  LEFT JOIN AI0010 AI0 ON AI0.AI0_FILIAL = SA1.A1_FILIAL AND AI0.AI0_CODCLI = SA1.A1_COD
                      AND AI0.AI0_LOJA = SA1.A1_LOJA AND AI0.D_E_L_E_T_ = ' '
 WHERE SA1.D_E_L_E_T_ = ' '
   AND SA1.A1_CGC IN (/* colar aqui a lista de CNPJs entre aspas, separados por vírgula */)
 ORDER BY A1_CGC, A1_COD, A1_LOJA
