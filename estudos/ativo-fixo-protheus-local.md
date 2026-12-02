# Estudo – Ativo Fixo (SIGAATF) no Protheus local

Ambiente: Protheus V12 local em `C:\TOTVS` (AppServer 7.00.240223P, release 24.3.0.1), Grupo **99 – TESTE**, Filial **01 – MATRIZ**, banco MSSQL `TOTVS` (tabelas `*990`).
Base: estudo trazido da sessão do dashboard (FIPECAFI Cap. 13 / CPC 27 + apostila Ativo Fixo V12), conferido contra o banco local em 27/11/2026, **somente leitura**.
Não usa nada da Live: nem dados, nem scripts, nem conexões.

---

## 1. Retrato do ambiente local (27/11/2026)

| Item | Situação local | Comentário |
|---|---|---|
| Bens (SN1990) | **407** ativos, todos na filial 01 | `N1_GRUPO` vazio em todos; `N1_PATRIM = N` (Ativo Fixo, deprecia) |
| Saldos (SN3990) | 407 linhas, **só tipo 01** (fiscal) | Não há tipo 10 (depreciação contábil/gerencial, CPC 27) |
| Valor original | R$ 12.150.811,94 | Depreciação acumulada já informada: R$ 6.085.676,95 |
| Aquisições | de 31/12/2001 a 27/03/2025 | Saldo de implantação (cadastro manual/legado) |
| Movimentos (SN4990) | **0** | Nenhuma depreciação, baixa ou transferência registrada pelo sistema |
| Grupos de bens (SNG) | **tabela não criada** | Nenhum grupo cadastrado ainda |
| MV_ULTDEPR (fil. 01) | `19800101` | Depreciação **nunca calculada** no ambiente |
| MV_TIPDEPR | 0 | |
| MV_ATFMOED | 1 | Só moeda 1 |
| MV_ATFSOLD | 2 | Baixa/transferência **sem** solicitação e aprovação |
| MV_ATFDPBX | 1 | |
| MV_ATFCTHR | 1 | |
| LPs do ATF (CT5990) | 807, 808, 80A–80D, 815, 816, 81A–81D, 821, 822, 827, 830–832, 836, 845–848, 850, 851, 890–893 | Cadastrados; falta conferir as contas de cada um |

### 1.1 Achado importante: contas dos bens não existem no plano local

Os bens apontam para contas de **10 dígitos** (`1208050001`, `1208060001`, `5202030001`…), mas o plano de contas local (CT1990, máscara `11123`) usa **11 dígitos** e outra estrutura:

| Classe | Conta do bem (local) | Deprec. acumulada (local) |
|---|---|---|
| Terrenos | 12030100001 | — (não deprecia) |
| Edificações | 12030100002 | 12030200001 |
| Móveis e utensílios | 12030100003 | 12030200002 |
| Veículos | 12030100004 | 12030200003 |
| Máquinas e equipamentos | 12030100005 | 12030200004 |
| Equip. de informática | 12030100006 | 12030200005 |
| Software (intangível) | 12040100002 | 12040200002 |
| Despesa de depreciação | 51020200001 | |
| Baixa de imobilizado | 53010100001 | |
| Venda / custo do ativo | 32020100001 / 32020200001 | |

**Consequência:** se a depreciação for contabilizada como está, os lançamentos vão para contas que não existem. Antes de contabilizar, é preciso (a) incluir essas contas no CT1 ou (b) corrigir as contas no SN3 / nos grupos de bens.

Também há **cerca de 30 bens com o par conta do bem × depreciação acumulada trocado**, por exemplo bem em `…050008` com depreciação em `…060009`, ou bem em `…050009` com depreciação em `1208020001`/`1209020004`. Esses bens precisam ser revisados.

Taxas encontradas: 0% (terrenos), 4% (edificações), 10% e 20%. Vale conferir com a IN RFB vigente.

---

## 2. O que do estudo original vale aqui

**Vale como está (regra do produto ou norma contábil):**
- Estrutura SN1 (bem) / SN3 (saldos, uma linha por tipo de ativo) / SN4 (movimentos); Grupo de Bens (SNG) e Configuração de Grupo (SNK).
- Tipo 01 = depreciação fiscal (linear); tipo 10 = depreciação contábil CPC 27 (linear, soma dos dígitos, redução de saldos, unidades produzidas, horas). Somente bens "N – Ativo Fixo" depreciam.
- Entrada por NF com TES que gera ativo, seguida de **Classificação de Compras**; cadastro manual só para legado.
- Custo = preço + impostos não recuperáveis + frete/instalação; ICMS/PIS/COFINS recuperáveis ficam fora.
- Baixa: crédito no custo, débito na depreciação acumulada e diferença em resultado. Transferência física não tem efeito contábil; transferência contábil troca conta, centro de custo ou filial.
- Depreciação mensal com cálculo e descálculo, MV_ULTDEPR e bloqueio de depreciação; ajuste contábil (LP 827) não pode ser cancelado.
- Fechamento: classificar compras → calcular → contabilizar → conferir com o **ATFR072** (Posição Valorizada) → conciliar com o razão.

**Não vale ou precisa adaptar no local:**
- Contas contábeis e LPs: usar o plano **local** (seção 1.1), nunca os da Live.
- Dados: o grupo 99 é base de teste. Os valores servem para exercitar as rotinas, não como referência real.
- Customizações: o local só tem `mycustom.rpo`. Pontos de entrada ou fontes próprios da Live podem não existir aqui.
- Limites fiscais citados no manual (2013): conferir os valores vigentes antes de usar.

---

## 3. Roteiro de testes sugerido (base 99)

> Testes que **gravam** (cálculo, contabilização, baixa) alteram a base de teste. Antes de começar, faça um backup do banco `TOTVS` ou combine um ponto de restauração.

1. **Plano de contas e grupos**
   - Decidir: ajustar as contas dos bens para o plano local ou criar as contas de 10 dígitos.
   - Criar os Grupos de Bens (SNG), um por classe: taxa, conta do bem, despesa, depreciação acumulada e centro de custo.
   - Vincular os 407 bens ao grupo certo (`N1_GRUPO`).
2. **Conferir os LPs do ATF** listados na seção 1 (depreciação, baixa, transferência): contas e históricos de acordo com o plano local.
3. **Posição inicial:** rodar o ATFR072 na data de hoje e conferir com R$ 12,15 mi de custo e R$ 6,09 mi de depreciação acumulada.
4. **Depreciação fiscal (tipo 01):** calcular um mês, conferir SN4 e N3_VRDACM1, e testar o **descálculo**.
5. **Depreciação contábil (tipo 10):** incluir tipo 10 em um bem de cada método (linear, soma dos dígitos, redução de saldos) e comparar com o tipo 01. A diferença é o controle auxiliar/LALUR.
6. **Entrada por compra:** NF de entrada com TES de ativo → Classificação de Compras.
7. **Baixa:** baixa total e parcial (quantidade/valor/percentual), com motivo, conferindo o ganho/perda contabilizado (32020100001 / 32020200001 / 53010100001).
8. **Transferência:** física (local/responsável) e contábil (conta/centro de custo).
9. **Opcional:** MV_ATFSOLD = 1 para testar solicitação e aprovação de baixa/transferência (altera parâmetro, combinar antes).
10. **Fechamento do mês:** contabilizar, conferir o razão × ATFR072 e conciliar.

---

## 4. Referências

- Apostilas TOTVS V12: `C:\Users\rrsa\Downloads\APOSTILAS\APOSTILAS` (Ativo Fixo V12).
- Manual FIPECAFI (Cap. 13 – Imobilizado), texto extraído mantido fora deste ambiente (material de estudo).
- Notas de origem: pasta de notas compartilhadas da sessão (`metodologia-integrada-ativo-imobilizado.md`, `protheus-mapa-de-modulos.md`, `fipecafi-boas-praticas-implantacao.md`, `apostilas-protheus-estudo.md`).
