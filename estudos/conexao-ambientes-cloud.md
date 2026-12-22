# Conexão com ambientes Protheus em cloud

Versão 1 · 02/12/2026 · **Documento interno**.
Script: [`tools/cloud/conectar_cloud.ps1`](../tools/cloud/conectar_cloud.ps1) · modelo de perfil: [`tools/cloud/perfil_exemplo.json`](../tools/cloud/perfil_exemplo.json).

## 1. Princípios de segurança (valem para todo ambiente)

1. **Senha nunca vai para prompt, chat, git, perfil ou e-mail.** Você digita uma única vez, no seu terminal (`-Acao Credencial`). O Windows guarda criptografada para o seu usuário nesta máquina (DPAPI), em `%APPDATA%\protheus-cloud\`. O Claude nunca vê a senha.
2. **Um perfil por ambiente** (cliente × homologação/produção), em `C:\TOTVS\cloud\perfis\` (**fora do git**). O perfil tem endereços e regras, nunca senha: o script recusa perfil com campo de senha.
3. **Produção é somente leitura**, salvo autorização formal do cliente registrada no perfil (`regras.contatoAprovacao`).
4. **Acesso ao banco, quando houver, com usuário somente leitura**; a conexão do script também pede intenção de leitura (`ApplicationIntent=ReadOnly`).
5. **Resultado de consultas e dados do cliente ficam no ambiente dele**: nada vai para os estudos nem para o repositório.
6. **Nunca usar** as conexões do projeto `dashboard_totvs` (Live da empresa).

## 2. Ficha de dados: o que pedir para cada ambiente

Peça ao cliente ou ao provedor (ex.: TOTVS Cloud) e preencha o perfil. **Senhas não entram na ficha**: são entregues ao consultor por canal seguro e gravadas por ele com o script.

| # | Dado | Exemplo | Para quê | Obrigatório? |
|---|---|---|---|---|
| 1 | Cliente e tipo de ambiente | Cliente X · homologação | Identificar o perfil e o nível de cuidado | Sim |
| 2 | **URL do SmartClient HTML** | `https://<host>:<porta>/webapp` | Acessar o Protheus pelo navegador | Sim |
| 3 | **Host e porta do AppServer** | `<host>` · `<porta>` | TDS (VS Code) e SmartClient desktop | Sim, para desenvolvimento |
| 4 | Conexão segura (SSL) | sim/não | Configuração do TDS | Sim |
| 5 | **Nome do ambiente** (environment) | `ENVIRONMENT`, `P12`, `HOMOLOG` | Login e TDS | Sim |
| 6 | Build do AppServer e release | `7.00.240223P` · `12.1.2510` | Compatibilidade do TDS, patches e includes | Sim |
| 7 | **Usuário Protheus** (e senha, por canal seguro) | `consultor.x` | Login no SmartClient e no TDS | Sim |
| 8 | Grupo de empresas, filial e **sufixo das tabelas** | `01` · `0101` · `010` | Consultas e scripts (`-v SUF=010`) | Sim, para diagnóstico |
| 9 | **URL do REST** | `https://<host>:<porta>/rest` | Integrações e testes de API | Se houver |
| 10 | **Acesso ao banco** (servidor, porta, banco, tipo, usuário somente leitura) | MSSQL · `P12_HOMOLOG` | Diagnósticos (`o2c_servicos.sql`, `validar_carga.sql`, `simular_obrigacoes.sql`, `auditar_configurador.sql`) | Se o provedor liberar |
| 11 | **VPN** (cliente, perfil, quem fornece) | FortiClient, OpenVPN… | Muitos provedores exigem VPN para TDS e banco | Se exigir |
| 12 | IP de origem a liberar (whitelist) | IP público do consultor | Provedores que liberam por IP | Se exigir |
| 13 | **Permissões**: pode alterar dados? compilar? aplicar patch? | não / não / não | Regras do perfil | Sim |
| 14 | **Responsável pelas aprovações** no cliente | nome e e-mail | Quem autoriza compilar, aplicar patch ou alterar | Sim |
| 15 | Janela de manutenção | sábado 22h–02h | Patch, reinício, cargas pesadas | Recomendado |
| 16 | Canal de suporte do provedor | portal, telefone | Reinício do AppServer, acesso ao banco, restauração | Recomendado |

**Em cloud gerenciada, como a TOTVS Cloud, é comum que:**
- **acesso direto ao banco não venha liberado por padrão**: solicitar ou combinar alternativa;
- **compilação, aplicação de patch e reinício** passem pelo processo do provedor (portal ou chamado);
- o acesso de desenvolvimento (TDS) exija VPN ou liberação de IP.

Confirmar cada item no contrato e no portal do provedor.

## 3. Passo a passo para um ambiente novo

1. **Criar o perfil:** copiar `tools\cloud\perfil_exemplo.json` para `C:\TOTVS\cloud\perfis\<perfil>.json` e preencher com a ficha (Seção 2). Nome sugerido: `<cliente>-<homolog|prod>`.
2. **Gravar as senhas** (você, no seu terminal):
   ```powershell
   C:\TOTVS\tools\cloud\conectar_cloud.ps1 -Perfil cliente-x-homolog -Acao Credencial
   ```
3. **Conectar a VPN**, se o ambiente exigir.
4. **Testar o acesso:**
   ```powershell
   C:\TOTVS\tools\cloud\conectar_cloud.ps1 -Perfil cliente-x-homolog -Acao Testar
   ```
   O teste confere DNS, portas, SmartClient HTML, REST e banco (só leitura, com conferência do sufixo pelo `SX2`) e grava log em `C:\TOTVS\cloud\logs\` (sem senha).
5. **Abrir o Protheus:** `-Acao Abrir`. Na tela de Parâmetros Iniciais, o programa inicial é **sempre `SIGAMDI`** (não digitar `FISA170` nem outra rotina: dá o erro "must be declared as main or user"). Conferir o ambiente no servidor, sem `_BOA`. A rotina se abre depois, pelo menu ou pela busca.
6. **Cadastrar no VS Code:** `-Acao TDS` mostra os dados para a tela *Add Server*. O usuário e a senha você digita na janela do TDS.
7. **Listar os ambientes:** `-Acao Listar` mostra todos os perfis e se as senhas já foram gravadas.

## 4. Prompt-padrão para iniciar o trabalho num ambiente cloud

Copie, preencha os campos `<...>` e cole no início da sessão. **Não coloque senha.**

```text
Vou trabalhar no ambiente cloud do cliente <NOME DO CLIENTE>, perfil <perfil>
(tipo: <homologação | produção>), arquivo C:\TOTVS\cloud\perfis\<perfil>.json.

Objetivo de hoje: <ex.: diagnóstico O2C | auditoria do Configurador de Tributos |
ensaio de carga | apoio no fechamento | desenvolvimento do fonte X>.

Regras:
1. Antes de tudo, rode C:\TOTVS\tools\cloud\conectar_cloud.ps1 -Perfil <perfil> -Acao Testar
   e me mostre o resultado. Se a VPN for exigida, me avise para conectar.
2. Respeite as permissões do perfil (regras.permiteEscrita / permiteCompilar /
   permiteAplicarPatch). Qualquer alteração, compilação, patch ou reinício só depois
   de eu confirmar, e com a aprovação de <responsável do cliente>.
3. Banco: somente leitura, com o sufixo de tabelas do perfil (empresa.sufixoTabelas).
   Use as ferramentas de C:\TOTVS\tools (diagnostico e migracao) com -v SUF=<sufixo> FIL=<filial>.
4. Nunca peça, leia ou mostre senhas. As credenciais já estão gravadas pelo script.
5. Dados e resultados do cliente não vão para os estudos nem para o git.
6. Não use o projeto dashboard_totvs nem as conexões dele.
```

## 5. Como as ferramentas do repositório rodam em cloud

| Ferramenta | Requisito | Se não houver acesso ao banco |
|---|---|---|
| `o2c_servicos.sql`, `validar_carga.sql`, `simular_obrigacoes.sql`, `auditar_configurador.sql` | Banco somente leitura + sufixo correto | Pedir ao provedor a execução (ou um acesso temporário de leitura), ou usar os relatórios padrão equivalentes |
| `gerar_layout.ps1` | Leitura do `SX2`/`SX3` (parâmetros `-Servidor`, `-Banco`, `-Sufixo`) | Gerar a partir de uma cópia do dicionário ou de um ambiente de mesma release |
| TDS / skills de desenvolvimento | AppServer acessível (VPN/IP) + permissão de compilar | Desenvolver no ambiente local e entregar o fonte para o processo de compilação do provedor |

**Banco com autenticação SQL:** hoje as ferramentas `.sql` são chamadas com `sqlcmd -E` (login do Windows). Para cloud com usuário SQL, o caminho seguro é rodar a consulta pelo `conectar_cloud.ps1`, que lê a credencial criptografada, em vez de digitar senha na linha de comando. Essa integração é uma evolução prevista.

## 6. Checklist antes de trabalhar em produção

- [ ] Perfil com `tipoAmbiente = producao` e permissões revisadas.
- [ ] Aprovação do cliente registrada para qualquer alteração.
- [ ] Janela de manutenção confirmada para patch ou reinício.
- [ ] Backup ou ponto de restauração confirmado com o provedor antes de alteração.
- [ ] Teste feito antes na homologação.
