# MILE – Model Integrator Layout Engine (importador nativo Protheus)

Fonte: TDN "MILE - Model Integrator Layout Engine" (framework), lido em 29/11/2026.

## O que é
Importa/exporta arquivos texto (TXT/CSV) para o Protheus usando um **layout** que liga as colunas do arquivo aos campos de um **adapter**:
- **1 = MSExecAuto**: rotina automática (só **inclusão**; modelos 1, 2 e 3).
- **2 = MVC**: fonte com `ModelDef` (inclusão ou inclusão/alteração pela chave única; alteração direta ou excluir/incluir). Único tipo que também **exporta**.
- **3 = Função**: o MILE lê o arquivo e entrega os dados a uma função nossa (estrutura MASTER/DETAIL).

Campo filial nunca vem do arquivo: usa a **filial corrente**.

## Onde fica
- Layouts: **SIGACFG > Ambiente > Aceleradores > MILE > Layouts** (`CFGA600`).
- Log: **Ambiente > Aceleradores > MILE > Log de Processamento** (`CFGA650`).
- No browse do CFGA600: Exportar/Importar layout (XML, para levar entre ambientes), **Processar TXT** (layout + arquivo + linha inicial), LOG, Ativar/Desativar, Documentação (relatório `CFGR600`).

## Montando um layout
- **Geral**: código, descrição, tipo de adapter, adapter (função ExecAuto ou nome do fonte MVC), tabela e ordem principal.
- **Formato**: 1 = largura fixa (origem `0001-0005`) ou 2 = separador (`|`, `;`, `,`, `/`, `-`, Tab; origem `0001` = 1ª coluna). Separador decimal ponto ou vírgula. Entrada multicanal sim/não.
- **Canais**: identificam o tipo de linha (ex.: `01` cabeçalho, `02` itens). Sem canais no arquivo → criar **canal fictício**, origem do canal `0000`, multicanal = Não, ocorrência Única.
  - ID Saída: MASTER/DETAIL (ExecAuto/Função) ou ID do submodelo (MVC). Ocorrência 1 (única) ou N (várias) por unidade de informação.
- **Campos**: seq., campo (SX3 ou do Model), origem, **Execução** (expressão com `xA`, `xB`…; ex. `Upper(xA)`, `Pad(xA,10)`, tratar milhar/datas), **Condição** (.T./.F.). Botão "Campos" preenche automaticamente.
- **Variáveis** PRIVATE por canal (mesma lógica de origem/execução).
- **Funções**: Pré execução, Pós execução, Trat. Dados, Valid. Operação (no MVC recebe o modelo preenchido; .F. pula a unidade).

## Executando
1. Manual: CFGA600 > **Processar TXT**.
2. Agendado: Scheduler com **`MILESCHIMP`** (parâmetros: layout, pasta, máscara `*.csv`). Os arquivos processados vão para a subpasta `\processed`.
3. Por código:
```advpl
#include "fwmile.ch"   // MILE_IMPORT / MILE_EXPORT
Local oMile := FWMile():New()
If oMile:SetLayout("MEULAYOUT")
   oMile:SetTXTFile("\import\arquivo.csv")
   oMile:SetOperation(MILE_IMPORT)
   If oMile:Activate()
      oMile:Import()
      If oMile:Error()
         ConOut(oMile:GetError())
      EndIf
   EndIf
   oMile:DeActivate()
EndIf
```
Exemplo real no padrão: `FINA694.prw` (importação de extrato de viagens). Rotinas como ATFA012/FINA050 testam `IsInCallStack("FWMILEIMPORT")` para se comportar diferente quando chamadas pelo MILE.

## Limites
- Linha de no máximo 1022 caracteres, com fim de linha CR+LF.
- O separador não pode aparecer dentro dos dados.
- O campo versão do layout é livre (não há versionamento).
- ExecAuto só faz inclusão.

## Comparação com o `UPCSV` (projeto em `C:\TOTVS\.vscode\UPCSV`)
UPCSV (Ovio, 2021) lê um CSV com `;` cuja 1ª linha traz os nomes dos campos e faz `RecLock` direto na tabela:
- não passa por validações, gatilhos nem ExecAuto/MVC;
- não trata filial;
- não tem log.

O MILE é o caminho nativo e seguro: passa pelas regras de negócio da rotina e grava log. O UPCSV não foi encontrado compilado no RPO.

## Layout PRD criado em 29/11/2026 (teste, Grupo 99/Filial 01)
- `PRD` = "Importacao de Produtos CSV": adapter MVC `MATA010`, tabela SB1, saída `SB1MASTER`, CSV `;`, decimal vírgula, sem multicanal, canal fictício `01`, origem do canal `0000`, só inclusão.
- Campos (origem = coluna do CSV): 1 B1_COD, 2 B1_DESC, 3 B1_TIPO, 4 B1_UM, 5 B1_LOCPAD. Ao confirmar, o MILE valida os obrigatórios do modelo.
- Tabelas do MILE no dicionário: XZ1 (layout), XZ3 (canal)… (não aparecem em sys.tables com esse nome).

## Dicas de automação da tela (Chrome / WebApp)
- Combos (`wa-combobox`) não aceitam clique no navegador automatizado: setar o `<select>` do shadowRoot (`selectedIndex`) e disparar `input` + `change`.
- Campos de texto: clicar, esperar 1 s e digitar (sem pausa perde caracteres); para valores longos, setar `value` por JS e depois clicar no campo e dar Tab para o servidor validar.
- Grid de campos: duplo clique na célula, digitar, Tab; seta para baixo na última linha cria nova linha.
- Janela do navegador interno pequena (remoto) atrapalha: usar o Chrome.

## Teste PRD 29/11/2026 – erro encontrado
- Log do MILE: tabela `XXE990` (XXE_ERROR = resumo, **XXE_COMPLE = pilha completa do erro**, XXE_XML = modelo enviado). Ler com `cast(cast(campo as varbinary(max)) as varchar(max))`.
- Layout fica gravado como XML em `XXJ990.XXJ_LAYOUT` (modelo CFGA600: XZ1 master, XZ2/XZ3 canal, XZ4 campos).
- Erro real: `cannot find function INCCPY in AppMap` no inicializador (X3_RELACAO) dos campos padrão SB1 B1_VM_PROC, B1_VM_I, B1_VM_GI, B1_VM_P e B1_OBS. A função não existe no RPO 2510 local (dicionário mais novo que o RPO?). Qualquer inclusão de produto via MVC (MILE ou tela) deve falhar até resolver.
