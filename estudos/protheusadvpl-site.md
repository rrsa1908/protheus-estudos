# ProtheusAdvpl – o que aproveitar para o Protheus local

Estudo de 01/12/2026 sobre https://protheusadvpl.com.br, blog do analista-programador **Adilio Costa**. O `robots.txt` permite robôs, inclusive de IA. Só fecha a área administrativa e o carrinho da loja, que vende cursos. Mesmo assim, o conteúdo é do autor: aqui ficam lições resumidas com nossas palavras e os links.

- **Pelo PowerShell** o site responde **406** (firewall de aplicação). Pelo navegador abre normalmente.
- **Perfil:** posts curtos e práticos, organizados por **módulo → rotina padrão**. Complementa o BlackTDN (que é mais de arquitetura e performance) e as skills oficiais da TOTVS.

## Como o site é organizado (79 categorias)

| Área | O que tem | Link |
|---|---|---|
| **Pontos de entrada por rotina** | SIGACOM (MATA103, MATA020, MATA094, MATA120), SIGAEST (MATA010, MATA310/311), SIGAFAT (MATA410), SIGAFIN (FINA050), SIGAOMS (OMSA200) | [categoria](https://protheusadvpl.com.br/category/protheus-programacao/advpl-avancado/pontos-de-entrada/) |
| **Rotinas automáticas (ExecAuto)** | MATA020, MATA094, MATA120, FINA050, MATA220 | [categoria](https://protheusadvpl.com.br/category/protheus-programacao/advpl-avancado/rotinas-automaticas-execauto/) |
| **Framework / infraestrutura** | AppServer, DBAccess, SmartClient HTML/WebApp, patches e compatibilidade, log do AppServer, monitoramento, APSDU, Configurador | [categoria](https://protheusadvpl.com.br/category/protheus-framework/) |
| **Dicionário** | SX3 (campos), SX6 (parâmetros) | [categoria](https://protheusadvpl.com.br/category/protheus-programacao/advpl-protheus-dados/dicionario-de-dados/) |
| **SQL** | BeginSQL/EndSQL, stored procedures (TCSPExec), FormatIn | [categoria](https://protheusadvpl.com.br/category/protheus-programacao/advpl-protheus-dados/sql-banco-de-dados/) |
| **Fundamentos ADVPL** | uma função por post: strings (PadR, StrTran, StrTokArr…), datas, números, arrays, blocos de código, tipos | [categoria](https://protheusadvpl.com.br/category/protheus-programacao/fundamentos-advpl/) |
| **Backoffice** | Compras, Estoque, Livros Fiscais (TES inteligente), documentos eletrônicos, TSS, **Contabilidade Gerencial (SIGACTB)** | [categoria](https://protheusadvpl.com.br/category/protheus-backoffice/) |
| **TDS / VS Code** | instalar o TOTVS VS Code e configurar o SmartClient nele | [categoria](https://protheusadvpl.com.br/category/protheus-programacao/tds-vscode/) |

## Lições que já se aplicam ao nosso ambiente

### 1. Help `SEMPERM` ao incluir lançamento contábil (CTBA101/CTBA102)
[Link](https://protheusadvpl.com.br/como-resolver-o-help-semperm-ao-tentar-incluir-um-lancamento-contabilctba101-no-totvs-protheus/)

- **Causa:** o usuário, ou o grupo dele, está sem o acesso **191 – Permite efetuar lançamentos manuais através da rotina de Lançamentos Contábeis**.
- **Onde corrigir:** SIGACFG → Usuário → Senhas → Usuários (CFGA510) → Alterar → Restrições de Acesso → Acessos → marcar a **191**.
- **Se continuar:** o usuário pode estar num grupo com a regra "Priorizar" o acesso por grupo. Nesse caso, marcar a 191 no **grupo** (CFGA520).
- **Para nós:** útil quando formos testar lançamentos na Contabilidade (SIGACTB) e na contabilização do Ativo Fixo. Alterar acessos de usuário só com pedido do Robson.

### 2. AppServer não sobe: "Thread Priority XX – Notified finalization for N live Threads" (nov/2025)
[Link](https://protheusadvpl.com.br/resolver-erro-thread-priority-appserver-protheus/)

- **Causa:** alguma **porta** do `appserver.ini` já está ocupada. Pode ser um AppServer antigo que travou, outro serviço como o TSS, ou conflito depois de trocar binários.
- **Diagnóstico:** `netstat -ano | findstr :<porta>` mostra o PID. Depois, `tasklist /svc | findstr <PID>` mostra o programa.
- **Solução:** encerrar o processo fantasma ou mudar a porta no ini.
- **Para nós:** aqui rodam **dois `appserver.exe`**, o do Protheus e o do License Server Virtual (portas 5555/2234/8020), além do processo `.dyncall-...-webapp` do WebApp na 8099. Antes de encerrar qualquer processo, conferir pelo caminho do executável qual é qual: o do License Server fica em `C:\TOTVS\TOTVSLicenseVirtual`. Encerrar processo ou mudar porta no ini só com confirmação do Robson. Portas do Protheus: 1257, 8099, 8080, 7890 (DBAccess).

## Para consultar quando precisar
- **Pontos de entrada e ExecAuto:** antes de criar um ponto de entrada (skill `entry-point-designer`), ver se o site já tem o da rotina, com exemplo de `PARAMIXB`.
- **Fundamentos:** referência rápida de funções de string, data e array, uma por post.
- **Infraestrutura:** patches e compatibilidade, WebApp, DBAccess e log do AppServer, para quando algo da virada 2510 der problema.
- **APSDU:** substituir ou replicar dados em massa. No ambiente local, só com pedido explícito, porque altera dados.
