# Notebook 2: instalação e divisão de clientes

Guia para preparar o segundo notebook do Robson (mesma rede do notebook 1) e dividir os clientes entre as duas máquinas.

Atualizado em 22/12/2026.

## Como fica a divisão

| O que | Notebook 1 (atual) | Notebook 2 |
|---|---|---|
| Protheus local (AppServer, DBAccess, banco `TOTVS`) | Sim | Não usado. Há um Protheus 12.1.2210/2310 antigo instalado, sem `C:\TOTVS\Erp`. |
| Estudos, ferramentas, skills, método, `CLAUDE.md` | Sim (git) | Sim (git, `git pull`) |
| Regras gerais | `estudos/regras-de-trabalho.md` | O mesmo arquivo, pelo git |
| Clientes | Os que ficarem aqui | Os que forem para lá |
| Memória do Claude | Só dos clientes daqui | Só dos clientes de lá |
| Perfis cloud (`cloud\perfis\*.json`) e pastas `clientes\` | Só dos clientes daqui | Copiados pela rede, só os clientes de lá |
| Senhas dos perfis (DPAPI) | Gravadas aqui | **Digitadas de novo lá** pelo Robson |

As senhas não podem ser copiadas: o Windows criptografa por máquina e por usuário. Perfis, pastas de clientes e memória **não vão pelo GitHub**, porque têm dados reais.

## Paridade: o que deixar igual (levantado no notebook 1 em 22/12/2026)

### Vem sozinho pela conta do Claude
- Conectores do claude.ai (Microsoft 365, Google Drive, GitHub, Canva etc.).
- Plugins do catálogo e skills sincronizadas da conta (engineering, data, finance, small-business etc.).
- Artifacts e tarefas agendadas na nuvem.

### Vem pelo git (depois de ligar o `C:\TOTVS` ao repositório)
- `CLAUDE.md`, `estudos\`, `tools\`, `metodo\`, `fontes\`, `.github\instructions\`.
- As skills do projeto em `.claude\skills\`: ambiente-cloud, implantacao-dados, implantacao-o2c-servicos, metodo, protheus-dev-local e as oficiais da TOTVS.

### Instalar no notebook 2 (o Robson aprova cada instalação)
| Item | Notebook 1 | Notebook 2 em 22/12 | Ação |
|---|---|---|---|
| Git | 2.55 | não tem | instalar (`winget install --id Git.Git -e`) |
| WebAgent | 1.1.3 | não tem | instalar a mesma versão |
| Extensão TDS (VS Code) | 2.1.7 | 2.0.11 | atualizar |
| Extensão Claude Code (VS Code) | 2.1.341 | ? | instalar |
| Pacote pt-BR do VS Code | sim | ? | instalar |
| Python 3.12 | sim | ? | instalar (só para o portal do método, `.claude\launch.json`) |
| Chrome + Claude in Chrome | 159 | 159, conectado | ok |
| FortiClient VPN | 7.0.14 | 7.2.3 | ok |

### Copiar à mão (não vai pelo git)
- `~\.claude\settings.json`: subagente em `haiku`, `enableWorkflows`, notificações, tema e os bloqueios do auto mode para `sqlcmd` com UPDATE/DELETE/INSERT. O bloco `autoMode.environment` descreve o notebook 1 e não deve ser copiado.
- `C:\TOTVS\.claude\launch.json` (portal do método).

### Não precisa no notebook 2
- SQL Server, SSMS, sqlcmd e ODBC (não há base local).
- Tarefas agendadas locais (vigilância do Protheus, alertas): ficam só no notebook 1, para não rodarem em dobro.
- Plugin Hostinger e os projetos fora do Protheus (KROMA FIT).

### Por cliente (só os clientes que forem para o notebook 2)
- `cloud\perfis\<cliente>*.json`, `cloud\<cliente>\` e `clientes\<cliente>\`, pela pasta compartilhada da rede.
- Os arquivos de memória do cliente.
- A entrada do servidor do cliente no `~\.totvsls\servers.json` (TDS).
- O perfil da VPN do cliente.
- As senhas, que o Robson grava de novo com `conectar_cloud.ps1 -Credencial`.

### Memória e Remote Control
- A memória do Claude fica presa à pasta da sessão. No notebook 2, trabalhar sempre numa sessão aberta em `C:\TOTVS`. Uma sessão em pasta temporária perde a memória.
- Deixar uma sessão do notebook 2 em `C:\TOTVS` com o **Remote Control** ligado. Assim o notebook 1 manda as tarefas por mensagem, e o Robson comanda tudo de um chat só.

## Passo a passo (o Robson faz)

1. Instalar o **Claude** (app desktop) e entrar com a mesma conta.
2. Instalar o **Git for Windows**.
3. Ligar `C:\TOTVS` ao repositório. Se a pasta não existir, clonar:
   ```powershell
   git clone https://github.com/rrsa1908/protheus-estudos.git C:\TOTVS
   ```
   Se ela já existir com conteúdo (caso do notebook 2), transformar a pasta em repositório sem mexer no que já está lá. O `.gitignore` ignora tudo fora de estudos, tools, método, fontes e skills.
   ```powershell
   cd C:\TOTVS; git init -b main; git remote add origin https://github.com/rrsa1908/protheus-estudos.git; git fetch origin; git checkout -t origin/main
   ```
   O login do GitHub abre no navegador.
4. No app do Claude, abrir uma sessão do Code com a pasta `C:\TOTVS`.
5. Instalar o **Chrome** com a extensão **Claude in Chrome**.
6. Instalar o **WebAgent** e a **VPN** de cada cliente que for para o notebook 2.
7. Se for compilar ou usar o TDS: instalar o **VS Code** com a extensão `totvs.tds-vscode`.
8. Colar o prompt inicial abaixo na primeira sessão.

## Prompt inicial (colar no Claude do notebook 2)

```
Este é o notebook 2 do Robson. Leia C:\TOTVS\CLAUDE.md, C:\TOTVS\estudos\regras-de-trabalho.md
e C:\TOTVS\estudos\notebook2-instalacao.md.
Nesta máquina não existe Protheus local: não rode sqlcmd nem procure o AppServer.
Aqui trabalhamos só nos ambientes cloud dos clientes: <CLIENTES>.
1. Confira o que já está instalado (Git, Chrome, extensão Claude in Chrome, WebAgent, VS Code + TDS)
   e me diga o que falta.
2. Confira se chegaram as pastas cloud\perfis e clientes\ e a pasta de memória copiada do notebook 1
   (\\<NOTEBOOK1>\memoria-notebook2). Se chegou, copie os arquivos para a sua pasta de memória e
   monte o MEMORY.md com uma linha por arquivo.
3. Grave na memória que as regras gerais estão em estudos/regras-de-trabalho.md.
4. Para cada perfil, me mostre o comando do conectar_cloud.ps1 -Credencial para eu gravar a senha,
   e depois teste o acesso com -Testar.
```

## Cópia pela rede (notebook 1 → notebook 2)

No notebook 1, o Claude separa numa pasta compartilhada só o que é dos clientes do notebook 2:
- `cloud\perfis\<cliente>.json` (sem senha);
- `clientes\<cliente>\`;
- os arquivos de memória daquele cliente.

Depois da cópia, esses arquivos saem do notebook 1, para cada cliente ficar numa máquina só. Isso só é feito com o ok do Robson.

## Regras para manter as duas máquinas iguais

- **Antes de começar o dia:** `git pull` nas duas máquinas.
- **Ao terminar:** commit e push do que mudou em `estudos/`, `tools/`, `metodo/` e nas skills.
- Regra nova que vale para todos os clientes vai para `estudos/regras-de-trabalho.md`, não só para a memória.
- O mesmo arquivo não deve ser editado nas duas máquinas no mesmo dia, para evitar conflito no git.
