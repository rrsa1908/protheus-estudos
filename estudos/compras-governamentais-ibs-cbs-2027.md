# Compras governamentais – IBS/CBS em 2027 (validação antes de parametrizar)

Estudo de 18/12/2026, ponto de partida para a parametrização de clientes públicos (órgãos federais, prefeitura, empresas públicas). Sem dados de cliente.

## 0. Decisão (18/12/2026)
**Parametrizar conforme a planilha do cliente.** Os pontos divergentes (P2, P3) ficam registrados abaixo como ressalva, e a definição tributária é responsabilidade do cliente. Alíquotas que vão para a parametrização:

| Grupo | tpEnteGov | IBS UF | IBS Mun | CBS | Total |
|---|---|---|---|---|---|
| 1. Federais (adm. direta, autarquias, fundações) | 1 | 0 | 0 | 6,3315% | 6,3315% |
| 2. Prefeitura | 4 | 0 | 0,0603% | 6,2712% | 6,3315% |
| 3. Empresas públicas | em branco | 0,05% | 0,05% | 10,40% | 10,50% |

A base do IBS/CBS é o valor do serviço menos os descontos incondicionais e o ISS. As retenções de IRRF, CSLL e ISS continuam como hoje.

## 1. Situação de cada premissa da planilha (ressalvas)

| # | Premissa da planilha | Situação | Observação |
|---|---|---|---|
| P1 | Redutor de 39,7% (Res. Senado 61/2026) | **A confirmar no texto oficial** | Há fonte citando 44,16% (cálculo TCU). Conferir a Resolução publicada. |
| P2 | Redutor sobre IBS **e** CBS em 2027 (10,50% → 6,3315%) | **Divergente** | Pelo art. 370 (fontes secundárias), em 2027 e 2028 o redutor é calculado só com a CBS. É preciso confirmar se ele também se aplica ao IBS de 0,1%. |
| P3 | Órgão federal: IBS zerado e somado à CBS (art. 473, §1º, I) | **Duvidosa para 2027** | A Res. CGIBS 6/2026 e o art. 372 dizem que a destinação ao ente vale para o **IBS** desde 2027, mas **não para a CBS** em 2027 e 2028 (a CBS entra 10%/ano de 2029 a 2033). |
| P4 | Prefeitura: CBS reduzida fica com a União e o IBS vai ao Município | **Coerente com a transição** | A planilha cita o art. 372, II, "a". Na regra permanente (art. 473, §1º, III) a CBS seria zerada; isso só passa a valer de forma gradual a partir de 2029. Falta definir se o IBS municipal é 0,0603% ou 0,10% (depende de P2) e se o IBS UF vai a zero. |
| P5 | Empresa pública fica fora (alíquota cheia) | **Confirmada** | O art. 472 (redação atual) fala em "pessoa jurídica de direito público interno". |
| P6 | Exceção: compra presencial com dispensa de licitação | **Confirmada** | Art. 472, parágrafo único, I, e art. 473, §2º. A planilha cita só o art. 75, II, da Lei 14.133; a lei fala em "presencial **e** dispensada". É preciso marcar isso **por pedido ou contrato**, não pelo cliente. |
| P7 | Não há cClassTrib próprio; usa-se `tpEnteGov` (1 União, 2 Estado, 3 DF, 4 Município, 5 consórcio, 6 CGIBS) e o grupo `gTribCompraGov` | **Confirmada (leiaute)** | Na NFS-e existem `pRedutor` e `gTribCompraGov` (totais). |

## 2. Protheus

- Pela TDN "Ente Governamental": `tpEnteGov` = campo **AI0_ENTGOV** (complemento do cliente, AI0); `pRedutor` = alíquota redutora definida **no Configurador de Tributos**; `gTribCompraGov` é gerado na nota.
  A página da TDN bloqueou a leitura automática (403). O Robson precisa abri-la e conferir o pacote mínimo e as regras.
- No banco local, ainda falta conferir se `AI0_ENTGOV` existe no SX3990 (o SQL Server local estava fora em 18/12).
- Desenho provável: o ente vai na AI0 e cada destinação tem um perfil de participante com suas regras (CBS reduzida, IBS UF, IBS Mun). Para a exceção presencial, é preciso uma regra ou TES específica.

## 3. Pendências para fechar
1. Ler o texto oficial: LC 214, arts. 370, 372, 472 e 473 (compilado no Planalto), Res. Senado 61/2026 e Res. CGIBS 6/2026 (destinação e redutor em 2027–2028).
2. Montar a tabela final de alíquotas por grupo para 2027 depois de resolver P2 e P3.
3. Conferir na TDN o tratamento do Protheus (AI0_ENTGOV, redutor no FISA170, pacote).
4. Confirmar com o fiscal do cliente que a planilha foi validada pelo consultor tributário dele.

## Fontes
- Arts. 472/473: https://modeloinicial.com.br/lei/LCP-214-2025/compras-governamentais-@__III_II
- Transição (CNM): https://reformatributaria.cnm.org.br/transicao-das-regras-de-destinacao-do-ibs-e-da-cbs-aplicaveis-as-compras-governamentais/
- Res. CGIBS 6/2026: https://www.cgibs.gov.br/upload/arquivos/202604/30084927-res-cgibs-n-6-30-abr-2026-regulamenta-o-ibs.pdf
- Redutor art. 370: https://simtax.com.br/redutor-cbs-ibs-vendas-governo-art-370/
- Estudo ABRASF: https://abrasf.org.br/images/2026/Not%C3%ADcias/VF_ESTUDO_T%C3%89CNICO_-_COMPRAS_GOVERNAMENTAIS_1.pdf
- TDN: https://tdn.totvs.com/display/public/PROT/Ente+Governamental
