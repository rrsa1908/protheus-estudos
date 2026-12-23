---
name: protheus-dev-local
description: Fluxo de desenvolvimento ADVPL/TLPP no Protheus local do Robson (C:\TOTVS, release 12.1.2510, banco TOTVS com sufixo 990) — do requisito ao teste no SmartClient e ao commit no GitHub. Use quando o Robson pedir para criar, alterar, corrigir ou estudar um fonte (.prw/.tlpp), relatório, tela MVC, ponto de entrada, consulta SQL, exportação para Excel ou endpoint REST neste ambiente, ou disser "desenvolver", "criar uma rotina", "fazer um fonte", "customização", "compilar meu fonte". Orquestra as skills oficiais da TOTVS instaladas em .claude/skills e aplica as regras do ambiente local.
---

# Desenvolvimento no Protheus local

Fluxo completo para desenvolver ADVPL/TLPP no ambiente **local de testes** do Robson. Responder sempre em português.

Este ambiente **não** é a produção da empresa. Nunca usar o projeto `C:\Users\rrsa\code\dashboard_totvs` nem as conexões dele.

## Regras que valem acima de qualquer outra skill

1. **Banco só leitura.** `SELECT` à vontade; `INSERT`/`UPDATE`/`DELETE` só com pedido explícito do Robson.
2. **Dicionário (SX) não se altera** sem pedido explícito. Campos e tabelas novos são feitos pelo Configurador, nunca por SQL.
3. **Compilar no RPO, aplicar patch ou reiniciar o AppServer: só depois de confirmar com o Robson**, mostrando o que vai ser compilado.
4. **Senhas:** nunca pedir, ler nem mostrar. A do TDS fica em `C:\TOTVS\tools\tds\auth.ini`, que não vai para o git.
5. **Encoding:** fonte que vai para o compilador precisa estar em **CP1252**.

## Fluxo

### 1. Entender o pedido
- O que a rotina faz, de qual módulo é (ATF, CTB, FAT…), quem usa, entrada e saída.
- Se faltar algo que muda o código (tabela, filtro, layout), perguntar antes de escrever.

### 2. Consultar o dicionário
- Usar a skill **`data-dictionary-lookup`**, mas com as tabelas **com sufixo 990**: `SX2990`, `SX3990`, `SIX990`, `SX6990`, `SX7990`, `SX1990`, `SX9990`, `SXB990`. As tabelas sem sufixo estão praticamente vazias.
- Dados ficam em `<ALIAS>990` (ex.: `SN1990`). Filtrar sempre `D_E_L_E_T_ = ' '` e a filial (`'01'`).
- Comando: `sqlcmd -S localhost -E -d TOTVS -W -s "|" -Q "..."`.

### 3. Escolher o padrão e a skill oficial

| O que vai ser feito | Skill |
|---|---|
| Consulta SQL / leitura de tabela | `query-builder` (prefere `FWExecStatement`) |
| Tela de cadastro | `mvc-generator` |
| Ponto de entrada | `entry-point-designer` |
| Exportar para Excel | `fwmsexcelxlsx-generator` |
| API REST (porta 8080, `/rest`) | `tlpp-rest-endpoint-generator` |
| Modernizar fonte antigo | `advpl-to-tlpp-migration` |
| Melhorar fonte existente sem mudar o comportamento | `refactor` |

### 4. Escrever o fonte
- **Local:** `C:\TOTVS\fontes\<MODULO>\` (ex.: `fontes\ATF\`, `fontes\CTB\`). Um assunto por fonte.
- **Nomes:** o ADVPL só considera os **10 primeiros caracteres** de um símbolo, e a `User Function` é chamada como `U_NOME`. Portanto, o nome da função pode ter no máximo **8 caracteres** (ex.: `User Function ATFEXP01` → `U_ATFEXP01`). Nome do arquivo igual ao da função principal.
- **Includes:** `C:\TOTVS\Erp\Protheus\include` (`#Include "TOTVS.ch"`, `"Protheus.ch"`, `"FWMVCDef.ch"`…).
- Documentar com **ProtheusDOC** (skill `documentation-writer`).
- Mensagens e títulos em português.

### 5. Converter e revisar
1. Skill **`utf8-to-cp1252-conversion`**: o arquivo gerado pelo Claude sai em UTF-8 e precisa ir para CP1252.
2. Skill **`code-review`**: revisão SonarQube, segurança e boas práticas. Corrigir antes de compilar.

### 6. Compilar (com confirmação)
Mostrar ao Robson a lista de fontes e perguntar se pode compilar. Depois, uma destas opções:
- **VS Code (TDS):** servidor **LOCAL** 127.0.0.1:1257, `secure=1`, ambiente `ENVIRONMENT`. O Robson conecta e digita a senha; compila o arquivo aberto.
- **CLI:** `C:\TOTVS\tools\tds\compilar.ps1 -Fonte <arquivo>`.
  ⚠ Em 01/12/2026, até o `-SoAutenticar` saía com código -1 e sem log. Se acontecer de novo, usar o VS Code e investigar o CLI à parte.
- Os fontes vão para o RPO custom `C:\TOTVS\ERP\Protheus\apo\mycustom.rpo`.
- Erro de **acesso exclusivo ao RPO**: o REST e os jobs prendem o RPO. A cópia `appserver.ini.excl_exp2611` (sem REST/jobs) existe para isso. Trocar o ini e reiniciar o AppServer só com confirmação, e voltar o ini normal depois (`appserver.ini.normal_exp2611`).

### 7. Testar
- SmartClient HTML: https://localhost:1257/webapp/ (desde o WebApp 10.2.5 a 8099 só mostra um aviso de mudança de porta), programa inicial **SIGAMDI**, usuário `Administrador`, grupo 99, filial 01, módulo da rotina (ex.: 01 Ativo Fixo, 34 Contabilidade Gerencial).
  - O Configurador não abre pela troca de módulo: usar o programa inicial **SIGACFG**.
  - Recarregar a página deixa a thread anterior órfã no AppServer (não há `InactiveTimeout`).
- Erros de execução: `C:\TOTVS\ERP\Protheus_Data\system\error.log`. REST: testar `http://localhost:8080/rest/...`.
- Conferir no banco (só leitura) o que a rotina gravou.

### 8. Registrar
- Anotar o que foi aprendido em `C:\TOTVS\estudos\` quando valer como estudo.
- Commit no repositório `C:\TOTVS` (GitHub privado `rrsa1908/protheus-estudos`). Mensagem em português e a linha `Co-Authored-By` de praxe.
- `git push`: a autorização já está salva no Windows. Se pedir login, rodar o push pelo Terminal do app (o shell do Claude não abre a janela de login).

## Armadilhas conhecidas

| Problema | Causa / solução |
|---|---|
| Acentos estragados depois de compilar | Fonte em UTF-8 → converter para CP1252 |
| Duas funções "iguais" | Nome com mais de 10 caracteres → encurtar |
| Consulta ao dicionário volta vazia | Tabela sem sufixo → usar `SX3990` etc. |
| Compilação recusada por RPO em uso | REST/jobs ativos → ini exclusivo (com confirmação) |
| "Compilou OK", mas a alteração não entrou | Patch aplicado com o VS Code já conectado: a sessão ficou presa ao RPO antigo. Reconectar o VS Code; o mais seguro é reiniciar o AppServer antes (com confirmação). Fonte: `estudos/blacktdn-protheus.md` |
| Help `SEMPERM` ao incluir lançamento contábil (CTBA101/102) | Falta o acesso **191** no usuário ou no grupo (SIGACFG → CFGA510/CFGA520). Alterar só com pedido do Robson. Fonte: `estudos/protheusadvpl-site.md` |
| AppServer não sobe: "Thread Priority … Notified finalization" | Porta ocupada → `netstat -ano \| findstr :1257` e `tasklist /svc \| findstr <PID>`. Atenção: o `appserver.exe` do License Server (`C:\TOTVS\TOTVSLicenseVirtual`) **não** é o do Protheus. Encerrar só com confirmação |
| Rotina lenta em volume | Processamento linha a linha (RBAR) → carga em lote com SQL (`INSERT INTO ... SELECT`); em temporária sem `R_E_C_N_O_` automático, gerar `MAX(R_E_C_N_O_)+ROW_NUMBER()`. Fonte: `estudos/blacktdn-protheus.md` |
| Relatório padrão sumiu na 2510 | Foi descontinuado → ver `estudos/github-protheus.md` (`jeanvga/relatorios-protheus-legado`) |
| Contas dos bens (1208…) não existem no plano local | Pendência do estudo de Ativo Fixo → ver `estudos/ativo-fixo-protheus-local.md` |

## Referências para o Robson consultar

- **TDN** (documentação oficial TOTVS): https://tdn.totvs.com
- **Estudos locais:** `C:\TOTVS\estudos\` (Ativo Fixo, MILE, virada 2510, `github-protheus.md`).
- **BlackTDN** (Naldo DJ): https://www.blacktdn.com.br. Lições resumidas em `estudos/blacktdn-protheus.md` e índice por assunto em `estudos/blacktdn-indice.md`. O `robots.txt` permite acesso. Pode ser lido para estudo, mas sem copiar os textos (são do autor). Os exemplos às vezes usam funções da biblioteca pessoal dele, que não são padrão.
- **ProtheusAdvpl** (Adilio Costa): https://protheusadvpl.com.br. Pontos de entrada e ExecAuto por rotina, infraestrutura, fundamentos. Resumo em `estudos/protheusadvpl-site.md`. O `robots.txt` permite acesso; pelo PowerShell responde 406, então ler pelo navegador. Sem copiar os textos.
- **Terminal de Informação** (Daniel Atilio): https://terminaldeinformacao.com. Tem fichas de tabelas (`/wp-content/tabelas/<alias>.php`), lista de parâmetros e artigos.
  **Só para o Robson ler no navegador.** O `robots.txt` do site bloqueia o Claude e outros robôs de IA: o Claude não deve acessar, coletar nem copiar o conteúdo.
