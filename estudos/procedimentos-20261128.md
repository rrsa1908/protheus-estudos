# Procedimentos de 28/11/2026 – Protheus local (C:\TOTVS)

## 1. Virada 12.1.2410 → 12.1.2510 (tarde)
Log detalhado: `C:\TOTVS\tools\virada\virada.log`. Plano: `estudos\virada-versao-plano.md`.

| Componente | Antes | Depois |
|---|---|---|
| AppServer | 24.3.0.1 | **24.3.1.9** (build 7.00.240223P-20260715) – antigo em `appserver_2410` |
| WebApp | 10.0.14 | **10.2.1** (`webapp.dll.10.0.14` guardado) |
| WebAgent | 1.0.24 | **1.1.2** (instalado com `/S`) |
| DBAccess | 24.1.0.0 | **26.1.0.1** – antigo em `C:\TOTVS\DBaccess_2410` |
| License Server Virtual | 3.6.3 | **3.7.2** (exigiu Java 11+ → Temurin JRE 17 via winget) |
| RPO | 2410 | **2510** em `apo\2510\tttm120.rpo` + LIB ONCA 16/10/2026 |
| Dicionário | 2410 | 2510 (UPDDISTR com simulação, empresas 99/01 e 99/02) |

Lições:
- 2510 exige **porta multiprotocolo** (não usar `MultiProtocolPort=0`), DBAccess ≥ 24.1.1.0 e License Server ≥ 3.7.0.
- TDS: `secure=1` com multiprotocolo.
- Patch exige **RPO exclusivo**: `JOBS=` e `[HTTPV11] Enable=0` no ini.
- Troca de senha do admin: ver memória `protheus-2510-troca-senha-admin`.

## 2. Atualização completa – expedição contínua (noite)
### Pacotes
- Portal: suporte.totvs.com → Downloads → busca `V12.1.2510 EXPEDICAO CONTINUA` (o filtro de versão do portal não funciona bem; usar palavra-chave + **Buscar**).
- São **acumulados**: só o mais recente de cada segmento importa.
- Baixados em `C:\TOTVS\pacotes\12.1.2510\expedicao_2026-11` e extraídos em `...\extraido\exp2611\<SEG>`.
- Segmentos aplicados: AGD, AGRO, COMEX, FSM, GCT, GFE, GS, GTP, JURI, LOC, MDT, MNT, OMS, PCP, PLS, RH, RH_MI, SGA, TAF, TMS, TSS_PROTHEUS, VAREJO, WMS + **SmartLink 2.7.6 ONCA**.
- Não aplicar: TSS puro (é do servidor TSS). Backoffice de 09/11 no portal = mesmo arquivo de 31/10 (já aplicado).

### Passo a passo
1. **Backup**: `C:\TOTVS\backup\pre_expedicao_20261128_2037\` (RPO, mycustom, systemload, ini) + `TOTVS_pre_expedicao_20261128_2037.bak` (VERIFYONLY ok).
2. **Modo exclusivo**: `appserver.ini.excl_exp2611` (cópia normal: `appserver.ini.normal_exp2611`).
3. **Patches em lote**: `bash C:\TOTVS\tools\tds\aplicar_lote.sh` (SmartLink primeiro; logs em `tools\tds\logs\lote_*.log`; sucesso = `MS_DBGAPPLYPATCH OK` + `End Build`).
4. **UPDDISTR automático (job)**: `bash C:\TOTVS\tools\virada\upd_lote.sh` → chama `upd_job.sh <SEG> sim|real` para cada pacote com `sdf\bra\sdfbra.txt`:
   - copia `sdfbra.txt` + `hlpdf*.txt` para `systemload`;
   - grava `systemload\upddistr_param.json`:
     `{"password":"…","simulacao":true|false,"localizacao":"BRA","sixexclusive":true,"empresas":["99"],"logprocess":true,"logatualizacao":false,"logwarning":false,"loginclusao":false,"logcritical":true,"updstop":false,"okfiletimeout":1800,"deletebkp":false,"keeplog":false,"oktoall":true}`
     (sem `oktoall` dá `error.oktoall inválido`);
   - ini com `[ONSTART] JOBS=UPDJOB` e `[UPDJOB] MAIN=UPDDISTR / ENVIRONMENT=ENVIRONMENT`;
   - sobe o AppServer, espera `systemload\result.json` (`{"result":"success"}`), derruba e restaura o ini;
   - ~1,5 min por pacote. Lote com trava (`upd_lote.lock`) – **nunca rodar dois lotes juntos**.
   - Resultado: 19/19 simulação e 19/19 real com "success".
5. **Arquivos extras** (conforme `*_manifest.json`): COMEX rdmakes/report/config → RootPath; RH rdmakes → `system\myprojects`; MDT/SGA → `\samples` (MV_DIRACA); JURI pdftotext → appserver.
6. **Modo normal**: ini normal restaurado, AppServer reiniciado, REST 200 / WebApp 200.

### Resultado
- Central de Diagnóstico (**Shift+F6** no módulo, menu ⋮): Expedição Contínua **Atualizado**, Binários **Atualizado**, LIB SmartLink 2.7.6 **Atualizado**.
- `TPH: OFF` / "Enviar dados" = `Request required`: exige License Server com código **TotvsId** (licença oficial). Não ligar a licença oficial neste ambiente de testes.
- RPO cresceu 726 MB → 1,45 GB (pendente: desfragmentar).

## 3. Firewall / rede
- Rede Wi-Fi marcada como **Privada**.
- Regras: "TOTVS AppServer local (Claude)" (programa) e "TOTVS portas locais" (1257, 8080, 8099, 21021), perfil Privado. Script: `tools\virada\liberar_firewall_totvs.cmd` (executar como administrador).

## 4. Pendências
1. Desfragmentar o RPO.
2. Aplicar menus 2510 (`25-10-06-BRA-MENUS_12_1_2510.ZIP`).
3. Ativo Fixo: contas 1208… fora do plano local.
