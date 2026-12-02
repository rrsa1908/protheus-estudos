# BlackTDN – o que aproveitar para o Protheus local

Estudo de 01/12/2026 sobre o blog https://www.blacktdn.com.br, do Marinaldo ("Naldo DJ", DNATech), um dos autores mais antigos de ADVPL ("Reverberando *Tudo em AdvPL*"). O blog tem 1.040 posts, de 2007 a 2026. Em 2025–2026 a maior parte é sobre o framework dele, o **FWWebEx**.

O `robots.txt` permite robôs, inclusive de IA. Mesmo assim, o conteúdo é do autor: aqui ficam **lições resumidas com nossas palavras** e links. O índice completo por assunto está em [`blacktdn-indice.md`](blacktdn-indice.md).

## Lições que já se aplicam ao nosso ambiente

### 1. "Compilou, mas o RPO não mudou" (ago/2026)
[Link](https://www.blacktdn.com.br/2026/08/dnatech-compilou-mas-o-rpo-nao-mudou-o.html)

- **O caso:** um patch foi aplicado com o VS Code já conectado. A sessão continua presa ao RPO que estava em memória, e as compilações seguintes podem dar "OK" sem ir de fato para o RPO novo.
- **O que fazer:** depois de aplicar patch ou pacote, **desconectar e reconectar o VS Code**. O mais seguro é **reiniciar o AppServer** de desenvolvimento antes de reconectar.
- **Para nós:** isso acontece exatamente no nosso fluxo. Aplicamos patches em lote (`tools/tds/aplicar_lote.sh`) com o AppServer no ar. Entrou como armadilha na skill `protheus-dev-local`. O reinício continua dependendo de confirmação do Robson.
- **Checklist quando uma alteração "não entra":** o ambiente é o certo? O fonte é o certo? Outro fonte define a mesma função? Compilou mesmo? O AppServer é o certo? **Algum patch foi aplicado depois que conectei?**

### 2. TCSQLExec x TCQuery (dez/2025)
[Link](https://www.blacktdn.com.br/2025/12/dnatech-tcsqlexec-x-tcquery-quando-o.html)

- **SQL pesado** (agregações, PIVOT, cálculo por período e centro de custo) deve ser executado no banco com `TCSQLExec`, gravando o resultado numa tabela temporária, view ou staging.
- **`TCQuery`** serve para navegar o resultado no ADVPL (`DbSkip`, `EOF`). Ele não é uma função: é um comando do pré-processador definido no `topconn.ch`.
- Alternativas citadas na TDN: `FWTemporaryTable` e `MPSysOpenQuery`. A skill `query-builder` prefere `FWExecStatement`.
- **Para nós:** útil para relatórios de Contabilidade e Ativo Fixo (saldos por conta e período). No ambiente local, gravar no banco só com pedido do Robson.

### 3. Parar de processar linha a linha (mai/2026)
[Link](https://www.blacktdn.com.br/2026/05/dnatech-otimizando-customizacoes.html)

- **O problema:** o padrão RBAR ("Row By Agonizing Row"), com loop em ADVPL fazendo uma busca por registro e `RecLock` ou `dbAppend` linha a linha, escala mal.
- **A solução:** carregar em lote com `INSERT INTO ... SELECT`, juntando as tabelas no SQL.
- **Armadilha:** tabela temporária criada com `CriaTrab`/`dbCreate` **não tem `R_E_C_N_O_` automático**. É preciso gerar no SELECT, com `MAX(R_E_C_N_O_) + ROW_NUMBER()`.
- **Armadilha:** as tabelas são físicas por grupo de empresas (aqui, sufixo `990`). Respeitar empresa e filial.

### 4. CTBR040 (Balancete) por filial (jan/2023)
[Link](https://www.blacktdn.com.br/2023/01/blacktdn-ctbr040-por-filial-e-possivel.html)

- Mostra como reaproveitar o `ReportDef` de um relatório padrão (TReport) e imprimi-lo filial por filial, zerando as quebras e totalizadores a cada filial. A paginação é controlada pelo ponto de entrada `MVCHANGE`.
- **Atenção:** o exemplo usa funções da biblioteca pessoal do autor (`ExecIn`, `dfv`, `CacheData`), que não existem no Protheus padrão. Serve como **ideia**, não para copiar e compilar.
- **Para nós:** temos só a filial 01, mas a técnica de estender um TReport padrão vale para os estudos de Contabilidade.

## Outros assuntos do blog que valem uma leitura
(links no índice)

- **Performance e threads:** série "Escalabilidade e Performance" (2015), uso de threads e IPC (`IPCGo`/`IPCWaitEx`), otimização de `aScan`, e o LogProfiler (mai/2026), que se lê com o `advtec-logprofiler-reader`.
- **SQL no Protheus:** Embedded SQL, "cadê o `D_E_L_E_T_`", CTE e PIVOT no MSSQL, processos set-based em TOPCONN (jun/2026).
- **Relatórios e Excel:** TReport, FWMsExcel/FWMsExcelEx (com freeze de linhas), conversão de planilha.
- **Contabilização:** exemplo de contabilização (2012) e contabilização por CSV (2016).
- **Dicionário:** atualização de dicionário e leitura de parâmetros SX6.
- **REST e JSON:** autenticação em webservices, JSON core, validação de JSON Schema, HTTPS com OpenSSL.
- **Clássicos muito visitados:** "Desvendando a função ParamBox" (2012) e "Chamando funções do menu sem login" (2011).
- **FWWebEx** (2025–2026): framework web do autor sobre TWebChannel (browse, MVC, kanban, wizard, gráficos), "sem REST obrigatório". O código está no GitHub `DNATechByNaldoDJ/fw.webex` (★61). É interessante, mas é um projeto pessoal, não oficial da TOTVS. Avaliar com calma antes de usar.

## Como usar daqui para frente
- Antes de escrever um fonte, procurar o assunto no [índice](blacktdn-indice.md) e ler o post no navegador.
- Exemplos com funções da biblioteca do autor precisam ser adaptados ao padrão, e o que for compilado passa pela skill `code-review`.
