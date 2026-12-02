# Plano – Virada de versão do Protheus local (C:\TOTVS)

Levantado em 28/11/2026, **somente leitura**. Nenhuma etapa será executada sem confirmação do Robson.

## 1. Versão atual

| Componente | Atual | Onde foi lido |
|---|---|---|
| Release (dicionário, SIGAMAT, menus, help) | **12.1.2410** (atualizado em 04/01/2025) | tabela `SYSTEM_INFO` (DIC, SIGAMAT, MENU…) |
| RPO padrão | `apo\TTTM120.RPO`, 423 MB, de 02/01/2025 | pasta `apo` |
| RPO custom | `apo\mycustom.rpo` (33 KB, 29/04/2025) + `appserver\tlpp.rpo` | pasta `apo` / `appserver` |
| Lib (framework) | fontes da lib compilados em **03/10/2024** (lib da 12.1.2410) | pilhas do `error.log` |
| AppServer | build **7.00.240223P-20241010**, versão 24.3.0.1 | `error.log` |
| WebApp (SmartClient HTML) | **10.0.14**, porta 8099 | `webapp.log` |
| SmartClient desktop | **não instalado** (só HTML) | — |
| DBAccess | **4.2, build 20240224-20241002** (24.1.0.0), porta 7890 | `dbconsole.log` |
| Dicionário | **no banco** (`StartSysInDB=1`): SX1–SXV, SIX, XX*, SYS_* | banco `TOTVS` |
| Banco | SQL Server 2022 Developer (16.0.1220.3), database `TOTVS`, 2,3 GB, 758 tabelas, recovery FULL | `sqlcmd` |
| Empresa | Grupo 99 (sufixo `990`), Filial 01 | — |
| Licença | License Server Virtual local, porta 5555 | — |
| Disco C: | ~107 GB livres | — |

**Atenção antes da virada:** o Windows **ainda não reiniciou de verdade**. Ele está ligado desde 18/11, com o mesmo SQL Server desde então e pouca RAM livre (o SQL deu o erro 701 de falta de memória em 27/11). É preciso fazer **Iniciar → Energia → Reiniciar** antes de começar. Também é recomendável limitar o `max server memory` do SQL Server.

**Situação para o upgrade (lido em 28/11):**
- `SYSTEMLOAD` tem 142 MB, com `sxsbra.txt`, `sx2.unq` e `hlppor/eng/spa.txt` da 2410. Esses arquivos devem ser trocados pelos da nova release.
- `SYSTEM` tem 7,4 MB, nenhum `.xnu` customizado, e não há `mpupdlog`, `TOTVSP*` ou `mpwizard` antigos.
- Não há `.tsk` antigo no appserver.
- Stored Procedures no banco: **0**. Não é preciso desinstalar nem reinstalar.
- Índices de usuário (SIX `PROPRI='U'`) sem NICKNAME: **0**.

## 2. A definir com o Robson
1. **Release de destino** (12.1.xxxx) e se a lib e os binários vão para a versão homologada dessa release.
2. **Escopo**:
   - (a) troca só de binários, RPO e lib, mantendo o dicionário; ou
   - (b) virada completa: binários + RPO + lib + **UPDDISTR** com o pacote de dicionário (diferencial ou completo) da release.
3. **Pacotes já baixados?** Onde estão? Fonte: só o Portal do Cliente / Central de Downloads da TOTVS.
   - AppServer e DBAccess da release
   - WebApp / SmartClient HTML
   - RPO padrão (`tttm120.rpo`) e `tlpp.rpo`
   - pacote de dicionário + `sdfbra.txt` / hlpdfpor / menus
   - patch da lib, se for separado
4. **Customizações**: recompilar os fontes do `mycustom.rpo` na nova release. Onde estão os fontes?

> Upgrade dentro da P12 = **dicionário diferencial + UPDDISTR**. O MP710TO120 serve só para migrar da P11 e não se aplica aqui.
> Destino provável: 2410 → **12.1.2510**, a confirmar. A 2410 e a 2510 usam a mesma família de AppServer, **Onça Preta 24.3.x**. Harpia (20.3.x) é das releases antigas; Arara Azul (26.3.x) é da 2610.
>
> | Componente | Atual (2410) | Destino (2510, Windows x64) |
> |---|---|---|
> | AppServer | 24.3.0.1 (build 7.00.240223P-20241010) | **24.3.1.9** (Onça Preta) |
> | WebApp | 10.0.14 | **10.2.1** (compatível com a 2410 e a 2510) |
> | LIB | lib da 2410 (out/2024) | **LIB_P12 TopConnect ONCA** da 2510 |
> | DBAccess | 24.1.0.0 (build 20240224-20241002) | **26.1.0.1** |
>
> Como o AppServer continua na família Onça Preta, a troca tende a ser mais simples: a estrutura do `appserver.ini` se mantém.
> TDN: Atualização básica P12 (pageId=271651871) · Dicionário Diferencial (pageId=366649057) · Atualizar Dicionário P12 (pageId=271415266).

**Pacotes do Portal do Cliente TOTVS (quem baixa é o Robson):**
- binário AppServer 12 Windows x64, build 24.3.1.9 (Onça Preta)
- WebApp 10.2.1 (SmartClient HTML; o desktop é opcional)
- DBAccess Windows x64, build 26.1.0.1
- RPO da release (`tttm120.rpo`) e `tlpp.rpo`
- LIB_P12 TopConnect ONCA (2510)
- acumulados / expedição contínua dos módulos usados (ATF, CTB…)
- dicionário **diferencial `SDFBRA.TXT`** e completo **`SXSBRA.TXT`**, `SX2.UNQ`
- helps `hlpdfpor/eng/spa.txt`

### Pacotes baixados (28/11) em `C:\TOTVS\pacotes\12.1.2510\`

Todos passaram no `unzip -t`. Nada foi descompactado.

| Pacote | Conteúdo conferido | Uso no plano |
|---|---|---|
| `26-07-15-P12_APPSERVER_BUILD-24.3.1.9_WINDOWS_X64.ZIP` | `appserver.exe`, dlls, **`dbapi.dll`**, **`tlpp.rpo`** | passo 6 (já traz o `tlpp.rpo` novo) |
| `26-10-20-TOTVS_DBACCESS_BUILD_26.1.0.1_WINDOWS_X64.ZIP` | `dbaccess64.exe`, `dbmonitor.exe`, `library\`, `client\dbapi.dll` | passo 7. Vem da pasta P12.1.2610 do portal; **confirmar no TDN que a 26.1.0.1 é homologada para a 2510**. O DBAccess novo costuma ser retrocompatível. |
| `26-07-02-P12_SMARTCLIENT_WEBAPP_10.2.1-WINDOWS_X64.ZIP` | só `webapp.dll` | passo 8 (troca da `appserver\webapp.dll`) |
| `25-10-06-REPOSITORIO_DE_OBJETOS_BRASIL_12_1_2510_TTTM120.RPO` | RPO, 606 MB | passo 9 → `apo\2510\tttm120.rpo` |
| `26-10-02-LIB_LABEL_16102026_P12_ONCA.ZIP` | `…ONCA-TTTM120.PTM` | passo 10 (patch da LIB via TDS) |
| `26-10-31_ATUALIZACAO_12.1.2510_BACKOFFICE_EXPEDICAO_CONTINUA.ZIP` | `…tttm120_op.ptm` + **`sdf\bra\sdfbra.txt` e `hlpdf*`** + configs CTB/FIN/FIS | passo 11. **Tem dicionário próprio**: rodar um 2º UPDDISTR depois do principal (passo 15b). |
| `…DICIONARIOS_DIF_12_1_2510.ZIP` | `sdfbra.txt` + **`sx2.unq`** | passo 12 |
| `…DICIONARIOS_COMPL_12_1_2510.ZIP` | `sxsbra.txt` + **`sx2.unq`** | passo 12 |
| `…HELPS_DIF_…` / `…HELPS_COMPL_…` | `hlpdf*.txt` / `hlp*.txt` | passo 12 |
| `…MENUS_12_1_2510.ZIP` | `siga*.xnu` (com `sigaatf.xnu`) | passo 19 (menus padrão em `SYSTEM`) |

O **`sx2.unq` da 2510 vem nos ZIPs de dicionário** (diferencial e completo). Não é preciso baixar o CHECKUNIQUE à parte para o CHECKDUPL.

## 3. Plano de execução (depois da aprovação)

**0. Planejamento**
- Disco livre: cerca de 3x (SYSTEM + banco). Tem 107 GB livres; o necessário é cerca de 7 GB. OK.
- Ler as Notas da Release.
- Rodar primeiro a **Simulação** do UPDDISTR.

**Preparação**
1. Reiniciar o Windows de verdade e confirmar RAM livre e SQL Server saudável.
2. Conferir as versões mínimas da release de destino: AppServer, DBAccess, WebApp, ODBC Driver e SQL Server.

**Backup**
3. Backup completo do banco: `BACKUP DATABASE TOTVS TO DISK='C:\TOTVS\backup\TOTVS_pre_virada_AAAAMMDD.bak' WITH COPY_ONLY, CHECKSUM`.
4. Backup a frio, com tudo parado: cópia de `Erp\Protheus\apo`, `Erp\Protheus\appserver` (com os `.ini`), `Erp\Protheus\include`, `Erp\Protheus_Data\system`, `Erp\Protheus_Data\systemload` e `DBaccess` (o banco não precisa ser copiado como arquivo: o `.bak` do passo 3 já o cobre) para `C:\TOTVS\backup\pre_virada_AAAAMMDD\`.

**Parada**
5. Derrubar os usuários, fechar o AppServer console, parar o serviço `.TOTVS_DBAccess`. O License Server pode ficar no ar.

**Troca de binários (nesta ordem)**
6. AppServer: **renomear** a pasta `appserver` para `appserver_2410`, descompactar a nova e copiar para dentro dela os itens antigos: `appserver.ini`, certificados, `webagent.json` e `tlpp.rpo` (se ele não vier no pacote).
7. DBAccess: renomear a pasta para `DBaccess_2410`, descompactar a nova e copiar o `dbaccess.ini`. Ajustar o serviço, se o caminho mudar. Usar o `dbapi.dll` que vem no pacote do AppServer; trocar pelo `client\dbapi.dll` do DBAccess só se o TDN pedir.
8. SmartClient HTML / WebApp: atualizar `appserver\webapp` e `webapp.dll`. Se houver instalador do WebAgent, desinstalar o atual e instalar o novo.

**Troca de RPO, lib e patches**
9. Copiar o novo RPO para uma **pasta nova**, por exemplo `apo\2510\tttm120.rpo`, e apontar o `SourcePath` para ela. A pasta antiga fica intacta para a volta.
10. Trocar o `tlpp.rpo` e aplicar a **LIB** pelo TDS/VS Code (patch).
11. Aplicar os **acumulados / expedição contínua** dos módulos usados.

**Dicionário (UPDDISTR, se o escopo for b)**
12. Colocar `SDFBRA.TXT`, `SXSBRA.TXT`, `SX2.UNQ` e `hlpdf*.txt` da nova release na `SYSTEMLOAD`. Os arquivos da 2410 vão para backup.
13. Limpeza:
    - `SYSTEMLOAD`: `*.DBF`, `*.DTC`, `*.IDX`
    - `SYSTEM`: `*.LOG`, `TOTVSP*.*`, `mpupdlog.*`, `mpwizard*`
    - `APPSERVER`: `*.TSK` (`mpupddistri.tsk`), `*.LOG`
14. Pré-checagens:
    - índices de usuário com NICKNAME: já OK (0 pendentes)
    - CHECKDUPL com o `SX2.UNQ` novo
    - Stored Procedures: não há
15. **UPDDISTR em modo exclusivo** (ninguém conectado):
    - fluxo: empresas → aceites → senha do Admin → `\DATA\` → só as opções obrigatórias + "Corrigir erros automaticamente"
    - fazer a **Simulação** antes da execução real
    - log: `SYSTEM\MPUPDLOG.LOG`
    - em erro crítico: corrigir, apagar os `.LOG` e o `.TSK` e rodar de novo. Mantendo o `.TSK`, ele retoma de onde parou.
15b. Aplicar o PTM da expedição contínua (se não tiver sido aplicado no passo 11), colocar o `sdf\bra` dela na `SYSTEMLOAD` e rodar o UPDDISTR de novo, com Simulação antes.
16. Rodar os compatibilizadores de módulo, se houver. O TAF tem roteiro próprio.

**Ajustes**
17. Atualizar os **includes** (`Erp\Protheus\include`) com os da nova release.
18. Revisar o `appserver.ini` com as chaves novas da release (General, WEBAPP, REST, LICENSECLIENT). Fazer backup antes de editar.
19. Recompilar os fontes customizados (`mycustom.rpo`) pelo VS Code/TDS ou pelo `tools\tds\compilar.ps1`. Reaplicar os menus customizados, se houver (hoje não há `.xnu` customizado).

**Testes**
20. Login pelo SmartClient HTML (8099), módulos Ativo Fixo e Configurador, REST `/rest` (8080), `error.log` limpo.
21. TDS: autenticar, compilar um fonte de teste e conferir o RPO.
22. Atualizar o `C:\TOTVS\CLAUDE.md` com as versões novas.

## 4. Plano de volta
1. Parar o AppServer e o DBAccess.
2. Voltar as pastas `appserver_2410` / `DBaccess_2410` (ou restaurar do backup), com os `.ini` antigos, e a `SYSTEMLOAD` da 2410.
3. Voltar o `SourcePath` para `apo\` (RPO antigo intacto).
4. Se o UPDDISTR tiver rodado: `RESTORE DATABASE TOTVS FROM DISK='...pre_virada...bak' WITH REPLACE`.
5. Subir os serviços e testar o login.
