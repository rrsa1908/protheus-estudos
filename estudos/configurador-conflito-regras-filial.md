# Como achar regras em conflito na mesma filial (Configurador de Tributos – retenção)

Método genérico (sem dados de cliente). Nasceu de um caso real: IR retido abaixo de R$ 10 em uma filial que tinha regras antigas de teste convivendo com as novas.

## Regra de negócio
Depende do cliente. Em um cliente (caso de origem deste estudo) a política é retenção **sempre por documento**, sem acumular por cliente nem por mês; lá, toda retenção com cumulatividade diferente de "por documento" é conflito. Em outro cliente, confirmar a política antes de classificar acúmulo como erro.

## Princípio
As regras do Configurador valem **por filial**. Os **códigos se repetem entre filiais com significados diferentes** (ex.: a retenção 000009 da Matriz não é a 000009 da outra filial). Nunca confie só no código: leia sempre na filial que está sendo analisada.

## Passo a passo (WebApp, só leitura)
1. **Trocar para a filial a analisar** (Trocar módulo → Filial). Confirmar no cabeçalho.
2. **Regra Financeira**: listar tudo e anotar, por tributo (PIS, COFINS, CSLL, IR, ISS): código, versão, início e fim de vigência, ativa ou não.
3. **Para cada regra financeira ativa**, Visualizar → aba *Regras Gerais* e anotar: regra de vencimento, de título, de cálculo, **de retenção** e de valores acessórios.
4. **Para cada regra de retenção citada**, Visualizar e anotar: cumulatividade (por documento / acumula por valor de impostos / base), valor mínimo, valor máximo, período, acumula por (cliente+loja…), filial de acúmulo, regra de cumulatividade.
5. **Montar a matriz** tributo × regra financeira × retenção × (acumula? mínimo?).
6. **Classificar os conflitos** pelos critérios abaixo.
7. Registrar o resultado antes de qualquer alteração. Bloquear = *Ativar/Desativar* na Regra Financeira (só ela tem o botão). Retenção e outras regras de apoio não bloqueiam: elas só deixam de valer quando nenhuma regra financeira aponta para elas.

## Critérios de conflito
| # | Conflito | Como reconhecer | Efeito |
|---|---|---|---|
| 1 | Duas versões da mesma regra com vigência sobreposta | início/fim se cruzam na lista | sistema pega a versão errada ou a mais recente |
| 2 | Duas regras financeiras ativas para o mesmo tributo, mesma filial e mesma vigência | duas linhas de IR (ou PIS…) sem encerrar uma | retenção duplicada ou regra imprevisível |
| 3 | Retenção que **acumula** (por cliente/mês) onde se queria **por documento** | **Tipo Cumulatividade** ≠ "4 - Por documento fiscal" (atenção: o "por documento" que funciona usa Cumulatividade "3 - Acumula por valor de impostos" + Tipo 4; ver [configurador-retencao-acumulado-x-documento.md](configurador-retencao-acumulado-x-documento.md)) | retém abaixo do mínimo porque o acumulado do mês passou do limite |
| 4 | Mínimo configurado em dois lugares | limite mínimo no tributo (TRxxxx) e mínimo na retenção | vale o que for avaliado primeiro; o outro engana quem testa |
| 5 | Mesmo código em filiais diferentes com significado diferente | descrições diferentes para o mesmo código | alteração "copiada" de outra filial aponta para regra errada |
| 6 | Retenções de teste órfãs | nenhuma regra financeira aponta para elas | poluição; risco de alguém apontar por engano |
| 7 | Regra de cumulatividade compartilhada | mesma regra de cumulatividade em retenções diferentes | acúmulo mistura tributos ou clientes |
| 8 | Retenção por outro caminho (legado) | natureza financeira com flag de IR/PCC, cadastro do cliente/fornecedor | retém fora do Configurador |
| 9 | Regra de entrada x regra de saída | regras "RETIDO ENTRADA" no mesmo tributo | confundir sentido do documento |

## Regras duplicadas (mesma configuração, códigos diferentes)
Objetivo: não criar mais uma regra quando já existe uma igual.
1. Na matriz do passo 5, compare as retenções pela **assinatura**: cumulatividade + mínimo + máximo + período + acumula por + regra de cumulatividade. Assinatura igual = duplicada.
2. Faça o mesmo com as regras financeiras: vencimento + título + cálculo + retenção + valores acessórios (e o tributo).
3. Antes de criar, procure na lista da filial uma regra com a mesma assinatura e **reaproveite**; se só a vigência muda, crie nova versão, não novo código.
4. Para limpar: aponte as regras financeiras para uma só retenção, bloqueie as financeiras sobrando e deixe as retenções órfãs como estão (não há exclusão segura se já tiveram movimento).
Limite do WebApp: não existe "onde é usado" nem comparação automática; a leitura é manual, regra por regra. No ambiente local dá para automatizar por SQL na tabela do Configurador; no cliente só com consulta ao banco autorizada.

## Antes de bloquear
- Bloquear a única regra ativa de um tributo faz o tributo **parar de reter**. Crie ou ative a substituta primeiro, com vigência contínua (sem buraco de datas).
- Fazer teste com valor abaixo e acima do mínimo, **com cliente novo** (o acumulado do mês contamina o teste).
- Conferir a data do documento contra a vigência.

## Teste que revela acumulação
Documento pequeno (abaixo do mínimo) com um cliente que ainda não teve nenhum documento no mês: se não reteve, o problema é acumulação do cliente; se reteve, é regra sem mínimo.
