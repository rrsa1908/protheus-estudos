# Retenção no Configurador de Tributos: acumulado x por documento (mínimo de PCC e IRRF)

Protheus 12.1.2510 · FISA170. Estudo genérico, sem dados de cliente, para reaproveitar em qualquer implantação.
Origem: casos testados em homologação de cliente em dez/2026 (notas de 110, 400, 900, 1.200 e 2.618 em 2 ou 3 itens).

---

## 1. As duas políticas possíveis

| Política | O que o cliente quer | Exemplo: 3 notas de R$ 110 no mês, mesmo cliente |
|---|---|---|
| **Por documento** | Cada nota é avaliada sozinha. Abaixo do mínimo não retém e **não leva saldo** para a próxima | Nenhuma nota retém |
| **Acumulado** | Soma as notas do período (mês), por cliente. Retém quando o acumulado passa do mínimo, inclusive o que ficou para trás | A nota que fizer o acumulado passar do mínimo retém o valor acumulado |

Pergunte ao fiscal do cliente qual política ele usa **antes** de configurar. Não suponha.
- Legislação federal (PCC e IRRF sobre serviços): fica dispensada a retenção de valor **igual ou inferior a R$ 10,00**. Confirme com o fiscal se ele usa 9,99 ou 10,00 e se agrupa por documento ou por período.
- PCC = PIS 0,65 + COFINS 3,00 + CSLL 1,00 = **4,65%**. O mínimo vale sobre a **soma dos 3** (retenção única), e não sobre cada tributo.

## 2. Onde o mínimo é avaliado

| Lugar | Campo | Avalia por | Comentário |
|---|---|---|---|
| Regra de Cálculo Doc. Fiscal (TR) | Aba "Regra de Limitação de Tributo": Valor Mínimo Manual + ação (1 considera, 2 zera, 3 não calcula) | **ITEM** da nota | Não há opção por documento. Os operandos de limite também são por item |
| Regra de Retenção | Vlr. Mínimo Retenção + Cumulatividade + Tipo Cumulatividade | Conforme a cumulatividade (ver 3) | É aqui que se define documento ou acumulado |
| Parâmetros SX6 (MV_BX10925, MV_VL10925, MV_RC10925) | Legado do PCC | Global | Não resolvem o mínimo por documento no Configurador. Não alterar sem o fiscal (valem para todas as filiais) |

**Regra de ouro:** o mínimo fica **em um lugar só**, na Regra de Retenção. A TR fica com Valor Mínimo **0,00**. Mínimo nos dois lugares engana quem testa.

## 3. Combinações testadas da Regra de Retenção

| Cumulatividade | Tipo Cumulatividade | Resultado na emissão da NF | Serve para |
|---|---|---|---|
| 1 - Não acumula | 4 - Por documento fiscal | ❌ **Ignora o mínimo**: com TR em 0 reteve 0,71 / 3,30 / 1,10 numa nota de R$ 110 | Nada (só funciona com mínimo na TR, que é por item) |
| **3 - Acumula por valor de impostos** | **4 - Por documento fiscal** | ✅ Soma os itens da nota e aplica o mínimo **pela nota**. A nota seguinte começa do zero | **Por documento** |
| 3 - Acumula por valor de impostos | Período (ex.: mensal) por Cliente+Loja, tipo diferente de 4 | Soma as notas do período do cliente. Nota pequena retém quando o acumulado do mês passa do mínimo | **Acumulado** |

Contraintuitivo: o "por documento" que funciona usa **"3 - Acumula por valor de impostos"**. O que define o escopo é o **Tipo "4 - Por documento fiscal"**. "1 - Não acumula" **não** é o caminho para mínimo por documento.

## 4. Desenho "por documento" (receita)

1. **Regra de Cumulatividade:** uma para o PCC, agrupando as 3 regras financeiras (PIS, COFINS e CSLL retenção), e outra só para o IRRF.
2. **Regra de Retenção PCC:** Cumulatividade 3, Vlr. Mínimo 9,99 (ou 10,00, conforme o fiscal), Período 4-Mensal, Acumula por 1-Cliente+Loja, Filial corrente, Data 1-Emissão, **Tipo 4-Por documento fiscal**, Regra de Cumulatividade = a do PCC.
3. **Regra de Retenção IRRF:** igual, com Vlr. Mínimo 10,00 e a Regra de Cumulatividade do IRRF.
4. **Regras Financeiras** (PIS, COFINS, CSLL e IRRF): Ajustar Vigência da versão atual (fim = véspera da virada) → Alterar (nova versão), com o Fim 31/12/2099 digitado **antes** do Início = virada → aba Regras Gerais → Regra de Retenção nova.
5. **TRs de retenção:** Valor Mínimo Manual **0,00**. Faça isso por último, porque a TR não tem vigência e vale na hora.

## 5. Desenho "acumulado" (receita)

Igual ao item 4, com duas diferenças:
- **Tipo Cumulatividade diferente de "4 - Por documento fiscal"**, com período (mensal) e "Acumula por" Cliente+Loja.
- Combinar com o fiscal se o acumulado é por filial corrente ou por raiz de CNPJ. Isso muda o campo Filial.

TR também com mínimo 0,00: o mínimo fica só na retenção.

## 6. Testes de aceite

| # | Nota | Por documento: esperado | Acumulado: esperado |
|---|---|---|---|
| 1 | 75 + 35 = 110 | nada | nada (acumulado 5,11) |
| 2 | Repetir o 1 (mesmo cliente e mês) | nada | nada (acumulado 10,23 de PCC → **verificar**, porque passa do mínimo e reteria o acumulado) |
| 3 | 200 + 200 = 400 | PCC 2,60 / 12,00 / 4,00; IR nada (4,00) | PCC + saldo acumulado; IR conforme acumulado |
| 4 | 900 + 300 = 1.200 | PCC 7,80 / 36,00 / 12,00; IR 12,00 | idem + acumulado |
| 5 | 500 + 400 = 900 | PCC 5,85 / 27,00 / 9,00; IR nada (9,00) | IR pode reter pelo acumulado |
| 6 | 789 + 1.222 + 607 = 2.618 | PCC 17,02 / 78,54 / 26,18; IR 26,18 | idem + acumulado |

- Para o desenho **acumulado**, faça os testes com um **cliente sem notas no mês**, porque o acumulado anterior contamina o resultado.
- Confira em Contas a Receber os títulos PI-, CF-, CS- e IR- de cada NF.
- Use a série de teste, não transmita e use data-base igual ou posterior à virada.

## 7. Sintomas e diagnóstico rápido

| Sintoma | Causa provável |
|---|---|
| Nota de vários itens retém só parte (ex.: só COFINS, ou CSLL/IR só do item maior) | Mínimo na TR, que é avaliado **por item** |
| Nota abaixo do mínimo retém valor pequeno (ex.: PIS 0,71) | TR em 0 e retenção "1 - Não acumula" (mínimo ignorado) |
| Nota pequena retém de repente, valor maior que 4,65% dela | Retenção **acumulada** por cliente/mês (política acumulado ativa) |
| Retém em duplicidade | Duas regras financeiras ativas para o mesmo tributo e vigência ([configurador-conflito-regras-filial.md](configurador-conflito-regras-filial.md)) |

## 8. Cuidados

- Os códigos (regras financeiras, TRs, retenções) se repetem entre filiais com significados diferentes. Leia sempre na filial certa.
- Uma retenção em uso não pode ser alterada (os campos ficam travados): crie uma nova e troque na nova versão da regra financeira.
- Rollback: Ajustar Vigência da versão nova + versão nova com a retenção antiga; TR de volta ao mínimo anterior.
- Ainda não validado: baixa, parcelamento, compensação, contabilização e reflexo no Reinf/EFD.
