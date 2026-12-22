# Regras de trabalho do Robson (valem em todas as máquinas)

Este arquivo reúne as regras gerais que o Robson definiu durante o trabalho. Elas valem em todos os clientes e nos dois notebooks. Ele fica no git para que o Claude de qualquer máquina leia as mesmas regras.

Regras e particularidades de **um cliente só** não entram aqui. Elas ficam na memória e na pasta `clientes\<cliente>\` da máquina que atende aquele cliente.

Atualizado em 22/12/2026.

## Reforma tributária
- **PIS e COFINS estão extintos a partir de 01/01/2027** (EC 132/2023, LC 214/2025), e a CBS os substitui. De 2027 em diante não existe cálculo nem retenção de PIS/COFINS. Se aparecer PIS/COFINS em configuração de 2027, é erro a corrigir. Em 2027 sobram como retenção federal o IRRF e a CSLL.
- Acordo no STF (21/12/2026): a cobrança da CBS e do IBS passa para 01/03/2027 e PIS/COFINS ficam até 28/02/2027. Decisão do Robson: manter as configurações com PIS/COFINS descontinuados a partir de 01/01/2027. O acordo afeta só a transmissão das notas, não as configurações.
- Antes de levantar qualquer dúvida tributária, conferir o cronograma em `estudos/configurador-tributos-reforma.md`.

## Protheus (qualquer ambiente)
- **Programa inicial sempre `SIGAMDI`.** Nunca digitar `FISA170` nem outra rotina na tela de Parâmetros Iniciais, porque dá o erro "must be declared as main or user". Depois de logado, abrir a rotina pelo menu ou pela busca. A senha quem digita é o Robson.
- **Pesquisar em browse:** clicar no ícone de colunas `||| ▾` ao lado de "Pesquisar", ir na aba **Coluna**, marcar só a coluna desejada, digitar o valor e clicar na lupa. Digitar direto sem escolher a coluna não filtra.
- **Configurador de Tributos:** a lista de regras mostra todas as filiais juntas. Filtrar pela coluna Filial ou pelo código da regra antes de ler, porque códigos se repetem entre filiais.
- **Testar regras fiscais sempre por pedido de venda:** incluir o pedido, conferir a planilha financeira em Outras Ações e gerar o documento de saída. **Nunca usar a Nota Fiscal Manual de Saída.** Só em homologação ou teste, nunca em produção.

## Clientes
- **Não misturar clientes.** Cada cliente tem regras próprias. Não aplicar a um o que foi decidido para outro, e perguntar antes de supor que é igual.
- **Validar antes do teste do cliente:** conferir a cadeia inteira (regra de cálculo, regra financeira, retenção, TES, natureza, cliente) e fazer o teste completo internamente antes de pedir teste à usuária do cliente. Nunca dizer "pode testar" sem esse teste interno.
- **Corrigir antes de testar:** havendo correção conhecida pendente, corrigir tudo antes de rodar o teste.
- **Esgotar antes de chamado na TOTVS:** consultas (só leitura), comparação de configuração, reprodução em teste e ajustes de configuração primeiro. Chamado só como último recurso, dizendo o que já foi tentado.
- **Cliente = código + loja + razão social** quando o Robson pedir dados de cliente de teste.

## Comunicação
- **Nunca enviar mensagem em nome do Robson** (WhatsApp, e-mail, Teams). O Claude redige o texto (destinatário e texto pronto para copiar) e o Robson envia. O Claude pode só ler respostas, abrindo apenas a conversa combinada.

## Documentação e git
- Todo manual ou passo a passo novo parte de `estudos/modelos/manual-consultor-modelo.md`.
- **Estudos sem dados reais:** nada de contratos, clientes ou valores nos estudos nem no git. Antes de cada commit, procurar números de contrato, códigos de cliente e valores.
- **Salvar sempre o estado do trabalho** (decisões, resultados de testes, caminhos, pendências e próximo passo) na memória ou em arquivos, para o Robson poder limpar a conversa sem perder contexto.
- O push é feito pelo Terminal do app (o login do GitHub abre no navegador).

## Boa Digital
- Sempre conferir os dias úteis (fins de semana, feriados nacionais, estaduais e de São Paulo capital, pontes) em apontamentos, prazos e rotinas agendadas.
