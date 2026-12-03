# Enviar os eventos da reforma (IBS/CBS) pelo Monitor de Eventos – TAFA635

> Manual do consultor no padrão `estudos/modelos/manual-consultor-modelo.md`.
> Inclusão, envio, acompanhamento, correção e cancelamento dos eventos de IBS/CBS vinculados à NF-e (modelo 55), no SIGATAF.

| Controle | |
|---|---|
| Versão | 1.0 – 2026-12-03 |
| Autor / revisor | Robson (com Claude) / — |
| Release / expedição | A partir da 12.1.2410; TAF com expedição contínua posterior a 01/2026 (lote: 07/2026) |
| **Status de validação** | [x] Só documentação (TDN "Monitor de Eventos – TAF – P12" e NT NF-e 2025.002 v1.53, por meio de material de terceiro lido em 03/12/2026) · [ ] Validado no ambiente local · [ ] Validado em cliente |
| Tema / etapa do método | taf › Eventos e transmissão; obrigacoes › Transmissão em teste |
| Testes e controles ligados | R10 · T08 · F (obrigações) |

No ambiente local o TAF nunca foi usado: as tabelas T7A–T7E não existem no banco, e o `MV_SPEDURL` está vazio (sem TSS). Validar só depois de instalar o TSS e ativar o Smart Schedule (ver seção 2).

---

## 1. Visão geral
**O que é:** o Monitor de Eventos é a tela (PO-UI) do SIGATAF onde se registram os eventos da reforma tributária ligados a uma **NF-e modelo 55**. Os eventos ajustam débitos e créditos de IBS e CBS na apuração assistida da Receita Federal (ex.: imobilização de um bem, crédito presumido, perda em transporte, aceite de nota de crédito).

> **Por que importa:** em 2026, cumprir as obrigações acessórias do IBS/CBS, entre elas estes eventos, é condição para a **dispensa do recolhimento**. Deixar de enviar pode fazer a empresa perder o benefício.

> **Empresa de serviços:** o Monitor só trata **NF-e modelo 55**. Não atende NFS-e, NFC-e nem CT-e. Numa empresa de serviços ele vale principalmente para as **NF-e recebidas**, quando a empresa é a **adquirente**: imobilização de bem comprado (211130), crédito presumido (211110), aceite de nota de crédito (211128) e perda em transporte FOB (211124). Os eventos de **emitente** (112xxx) só se aplicam se a empresa também emite NF-e.

O fluxo é sempre o mesmo:

```mermaid
flowchart LR
  A[NF-e 55 autorizada<br/>com IBS/CBS] --> B[Integrada ao TAF<br/>C20 / C30 / C35]
  B --> C[Monitor TAFA635<br/>filtrar, escolher evento e nota]
  C --> D[Revisar e enviar]
  D --> E{Smart Schedule<br/>e TSS ativos?}
  E -- Não --> F[Fica em Solicitado]
  E -- Sim --> G[TSS transmite<br/>SPED150 → SVRS]
  G --> H{Retorno}
  H -- Autorizado --> I[Enviado]
  H -- Rejeitado --> J[Falha de envio<br/>editar e reenviar]
```

## 2. Pré-requisitos
**Ambiente (usuário-chave / TI):**
- [ ] TAF com expedição contínua **posterior a 01/2026**; para inclusão em lote, **07/2026** ou mais nova.
- [ ] Tabelas **T7A, T7B, T7C, T7D, T7E** (lote: **T7I**; log de processamento na **T7D**).
- [ ] Rotina `TAFA635` no menu do SIGATAF: SIGACFG > Ambiente > Cadastro > Menu (`CFGX013`).
- [ ] **Smart Schedule** habilitado e em execução no Configurador. O schedule antigo **não** transmite os eventos.
- [ ] **TSS** configurado em `MV_SPEDURL`.
- [ ] Antes do primeiro envio: SIGAFAT > Atualizações > NF-e e NFS-e > NF-e Sefaz > Outras Ações > Parâmetros > **Eventos** > OK. Nesta tela também se escolhe o **ambiente (homologação/produção)**.
- [ ] Integração ERP → TAF ativa: **TSI** ou **Integração Smart Schedule** (ao menos uma; a troca do TSI para o Smart Schedule é definitiva).
- [ ] Tamanho de `T7A_CHVELE` igual ao de `C20_CHVELE` (44). Se forem diferentes, o Monitor avisa.

**Nota fiscal:**
- [ ] NF-e **modelo 55**, **autorizada** na SEFAZ, com **IBS e CBS calculados**.
- [ ] Integrada nas tabelas **C20**, **C30** e **C35**, com `C20_CHVELE` (chave) e `C20_UF` preenchidos.
- [ ] Tributos na C35 (`C35_CODTRI`): **CBS** 000031–000033 e 000039–000041; **IBS** 000042–000049.

**Pessoas:**
- [ ] Usuário com acesso ao SIGATAF e à `TAFA635`.
- [ ] Fiscal-chave definido para decidir qual evento usar em cada situação.

Consulta de conferência (só leitura; ajustar o sufixo e a filial):
```sql
-- P01 tabelas do Monitor, parâmetro do TSS e tamanho das chaves
SELECT name FROM sys.tables WHERE name LIKE 'T7[A-EI]___';
SELECT X6_VAR, X6_CONTEUD FROM SX6990 WHERE X6_VAR = 'MV_SPEDURL' AND D_E_L_E_T_ = ' ';
SELECT X3_CAMPO, X3_TAMANHO FROM SX3990 WHERE X3_CAMPO IN ('T7A_CHVELE','C20_CHVELE') AND D_E_L_E_T_ = ' ';
-- P02 NF-e do período integradas ao TAF com IBS/CBS (C20 x C35)
SELECT C20_NUMDOC, C20_SERIE, C20_CHVELE, C20_UF, COUNT(C35_CODTRI) qtd_trib_ibscbs
  FROM C20990 C20
  JOIN C35990 C35 ON C35.D_E_L_E_T_ = ' ' AND C35.C35_FILIAL = C20.C20_FILIAL AND C35.C35_CHVNF = C20.C20_CHVNF
 WHERE C20.D_E_L_E_T_ = ' ' AND C35.C35_CODTRI BETWEEN '000031' AND '000049'
 GROUP BY C20_NUMDOC, C20_SERIE, C20_CHVELE, C20_UF;
```
A ligação C20 × C35 (`C20_CHVNF` = `C35_CHVNF`) foi conferida no dicionário local; conferir também no SX3 do cliente.

## 3. Decisões antes de começar
| Decisão | Opções | Quem decide |
|---|---|---|
| **Ambiente de transmissão** | Homologação (testes) × Produção | Fiscal + TI. **Homologação até o aceite**; nunca enviar em produção a partir do ambiente Protheus de homologação |
| **Qual evento** para cada situação | Ver o guia da seção 6 | Fiscal-chave |
| **Individual ou lote** | Individual: 1 nota, campos já preenchidos, você escolhe o item · Lote: várias notas, **mesmo evento**, campos digitados uma vez e aplicados a todas, itens gerados automaticamente | Usuário, conforme o volume |
| **Tipo de autor** | Emitente (fornecedor) · Destinatário (adquirente) · Sucessora | Determinado pelo evento e pelo papel da empresa na nota |

## 4. Passo a passo – Incluir um evento (1 nota)
1. **Abra o Monitor.** SIGATAF > Monitor de Eventos (`TAFA635`).
   - Leia o painel **Informações do Ambiente** e o **sino** (canto superior direito). Com "**TSS Não Conectado**" ou "**Smart Schedule Inativo**", **não envie**: acione a TI (os eventos ficariam parados em "Solicitado").
2. **Filtros de Df-e.** **+ Inclusão de Evento** > **Inclusão individual**.
   - Período (data inicial e final), Tipo de Documento (**Entrada** ou **Saída**), Espécie **NF-e**.
   - Opcional: CNPJ, NCM, CFOP, **cClassTrib** e finalidade (nota de débito ou de crédito). **Avançar**.
3. **Evento e documento.**
   - **Eventos:** escolher o código (seção 6).
   - **Documento:** pesquisar e escolher **uma** nota. A lista **não** é filtrada pelo evento: ela mostra todas as NF-e 55 autorizadas e integradas. Cabe ao usuário escolher a nota certa.
   - Evento por item: **Itens do Documento** > marcar o item.
   - Conferir os campos: **Estado Autor**, **Tipo de Autor**, valores de CBS/IBS e quantidades. **Avançar**.
4. **Revisar envio.** Conferir evento, nota, itens e valores > **Enviar**.
5. **Acompanhar** (seção 5): o esperado é o status **Enviado**.

## 4.1 Passo a passo – Incluir eventos em lote
1. **+ Inclusão de Evento** > **Inclusão em lote**; preencher os filtros > **Avançar**.
2. Escolher **um** evento e marcar todas as notas que vão recebê-lo. Não dá para misturar tipos de evento no mesmo lote.
3. Preencher os campos do evento **uma vez**; eles valem para todas as notas. Ex.: 112150 com a mesma nova data de entrega.
4. Revisar a lista de notas > **Enviar** > **Ir para o Monitor**. A janela pode ser fechada; o processamento continua.
5. A transmissão continua sendo **um evento por vez**, como a nota técnica pede.

## 5. Acompanhar, corrigir e cancelar
**Acompanhar:** filtros Período, Status e Eventos > **Aplicar Filtro**. Aba **Lotes** ou **Eventos por Nota** (expandir a nota pela seta) > **Atualizar**.

| Status do evento | Significa | Fazer |
|---|---|---|
| Solicitado | Gravado, aguardando transmissão | Aguardar; se demorar, ver o alerta do Smart Schedule/TSS |
| Enviado | Autorizado | Nada |
| Falha de envio | Rejeição da SEFAZ ou erro de schema no TSS | Corrigir (abaixo) |
| Sol. Cancelamento | Cancelamento pedido | Aguardar |
| Cancelado | Cancelado com sucesso | Nada |

Lote: Solicitado, **Parcialmente Enviado**, Enviado, Falha de envio, Sol. Cancelamento, Cancelado. Com "Parcialmente Enviado", usar **Consultar** (relatório SmartView) para achar as notas com falha.

| Ação (menu "…" do evento ou do lote) | Para que serve |
|---|---|
| Detalhamento | Data, hora, protocolo, XML enviado e XML de retorno da SEFAZ |
| Editar | Corrigir evento **não autorizado**; gera nova transmissão |
| Retransmitir | Transmitir o evento de novo |
| Cancelar Evento | Cancelar evento já autorizado (gera o 110001) |
| Reenviar / Cancelar / Consultar | O mesmo, para o lote inteiro |

**Corrigir uma falha:**
1. Abrir o **Detalhamento**.
2. Ler o XML de retorno (tabela de rejeições abaixo).
3. **Editar**, corrigir e salvar.
4. Acompanhar até **Enviado**. As tentativas ficam no log (T7D).

**Cancelar:** evento **autorizado não se edita**, só se cancela. Use **Cancelar Evento**: o sistema gera o **110001**, que tem que ser do **mesmo autor (CNPJ) e da mesma UF** do evento original e levar o protocolo dele. Não existe cancelamento de cancelamento. Depois de cancelar, incluir um evento novo com a informação certa.

**Log:** no menu lateral, segundo ícone (**Logs de Eventos**). Informar ao menos um filtro (eventos, período de envio ou status); sem filtro, a consulta não roda. O relatório sai em SmartView, agrupado por evento e nota, e pode ser exportado.

### Rejeições mais comuns
| Código | Causa | Correção |
|---|---|---|
| 574 / 575 | Autor diferente do emitente / do destinatário da NF-e | Corrigir o **Tipo de Autor**: o CNPJ da empresa tem que ser o do papel informado |
| 1096 | Item não existe na NF-e | Selecionar os itens de novo |
| 1097 / 1098 | Valor de IBS / CBS maior que o do item | Informar valor igual ou menor que o do item |
| 1100 / 1101 | Quantidade imobilizada / consumida maior que a do item | Quantidade igual ou menor, **na unidade da nota** |
| 1049 | Crédito presumido em NFC-e | O 211110 só vale para NF-e 55 |
| 1055 | `cCredPres` inexistente | Conferir o código no Anexo IV da NT |
| 1050 / 1053 / 1054 / 1058 | IBS ou CBS de crédito presumido informado sem poder, ou faltando | Seguir o que o `cCredPres` exige ou proíbe |
| 459 / 460 | Evento a cancelar não existe / protocolo diferente | Conferir se o original foi autorizado e o protocolo |
| 1113 / 1178 | Autor ou UF do cancelamento diferente do original | Cancelar pela mesma empresa e UF que enviou |

## 6. Guia dos eventos (NT NF-e 2025.002 v1.53, item 8)
Todos valem **só para NF-e modelo 55**, são autorizados na **SVRS** e são obrigatórios desde **janeiro/2026**, sempre que a situação ocorrer.

| Código | Evento | Quem envia | Tipo de autor | Nível | Informar |
|---|---|---|---|---|---|
| 112110 | Pagamento integral, para liberar o crédito presumido do adquirente | Fornecedor | Emitente | Nota | Indicador de quitação (sempre 1) |
| 112120 | Importação em ALC/ZFM não convertida em isenção | Importador (emitente da NF-e de importação) | Emitente | Item | IBS, CBS, quantidade e unidade que não cumpriram os requisitos |
| 112130 | Perda, perecimento, roubo ou furto no transporte do **fornecedor (CIF)** | Fornecedor | Emitente | Item | IBS, CBS, quantidade sinistrada; crédito das aquisições a estornar |
| 112140 | Fornecimento não realizado com pagamento antecipado | Fornecedor | Emitente | Item | Sobre a nota de débito tipo 06: IBS, CBS e quantidade não fornecida |
| 112150 | Nova data de previsão de entrega | Fornecedor | Emitente | Nota | Nova data (aceita lote) |
| 211110 | Apropriação de crédito presumido | Adquirente (ou fornecedor, para corrigir) | Destinatário / Emitente | Item | Base, `cCredPres`, percentual e valor de IBS e/ou CBS |
| 211124 | Perda, perecimento, roubo ou furto no transporte do **adquirente (FOB)** | Adquirente | Destinatário | Item | IBS, CBS, quantidade sinistrada |
| 211128 | Aceite de débito por nota de crédito | Adquirente | Destinatário | Nota | 1 – Aceite / 0 – Não aceite |
| 211130 | Imobilização de item | Adquirente | Destinatário | Item | IBS, CBS, quantidade imobilizada (LC 214/2025, art. 40, I) |
| 211140 | Crédito de combustível | Adquirente da cadeia de combustíveis | Destinatário | Item | IBS, CBS e quantidade consumida (arts. 172 e 180) |
| 211150 | Crédito de bens/serviços que dependem da atividade do adquirente | Adquirente | Destinatário | Item | Crédito de IBS e de CBS |
| 212110 / 212120 | Manifestação sobre transferência de crédito de IBS / CBS na sucessão | Empresa sucessora | Sucessora | Nota | 1 – Aceite / 0 – Não aceite |
| 110001 | Cancelamento de evento | Mesmo autor do original | Mesmo do original | Evento | Código e protocolo do evento cancelado |

- **Não usar:** o **211120** (consumo pessoal) foi **eliminado** na versão 1.40 da NT; se aparecer na lista, consultar o fiscal.
- **Não enviados pela empresa:** o 412120 e o 412130 são do Fisco, resposta à sucessão.
- **Nível Item:** escolher os itens e informar valores e quantidades por item. **Nível Nota:** vale para a nota inteira.

**Mais prováveis numa empresa de serviços** (como adquirente de NF-e): 211130, 211110, 211128 e 211124. Confirmar com o fiscal.

## 7. Evidências do teste
Em **homologação**, com uma NF-e de teste autorizada e integrada:

| ID | Cenário | Esperado | Como conferir | OK |
|---|---|---|---|---|
| R10a | Alerta de ambiente | Sem faixa vermelha; sino sem alerta | Print da tela inicial | [ ] |
| R10b | Evento individual por nota (ex.: 211128) | Solicitado → Enviado, com protocolo | Detalhamento + T7D + SPED150 = 6 | [ ] |
| R10c | Evento por item (ex.: 211130) | Item e valores ≤ os da nota; Enviado | Detalhamento | [ ] |
| R10d | Rejeição provocada (ex.: valor maior que o item → 1097/1098) | Falha de envio; corrigir, reenviar e chegar a Enviado | Log T7D com as duas tentativas | [ ] |
| R10e | Cancelamento | 110001 do mesmo autor e UF; status Cancelado | Detalhamento | [ ] |
| R10f | Lote (ex.: 112150, se a empresa emitir NF-e) | Enviado ou Parcialmente Enviado, com a Consulta explicando | Relatório SmartView | [ ] |

Status do TSS na **SPED150**: 1 a processar · 2 em processamento · 3 falha de schema · 5 rejeição · 6 autorizado.

## 8. Cuidados
> ⚠️ **Evento autorizado não tem edição.** Só o cancelamento 110001, pelo **mesmo CNPJ e UF**, seguido de um evento novo. Conferir autor, itens e valores **antes** de enviar.

> ⚠️ **O Monitor não filtra a nota pelo evento.** Ele lista todas as NF-e 55 integradas; a escolha errada só aparece na rejeição da SEFAZ (ou, pior, é aceita com a nota errada).

- **Eventos parados em "Solicitado"** = Smart Schedule inativo ou TSS fora do ar.
- **Nota não aparece:** não integrada ao TAF, não é modelo 55, não autorizada ou sem IBS/CBS na C35.
- **Ambiente:** a definição homologação/produção fica no SIGAFAT (Parâmetros > Eventos). Conferir antes do primeiro envio real.
- **NFC-e, CT-e e NFS-e** não são tratadas pelo Monitor.
- **APIs:** eventos incluídos ou cancelados por API também aparecem no Monitor. Combinar com a TI quem envia o quê, para não duplicar.
- **Alerta de tamanho de `T7A_CHVELE` × `C20_CHVELE`:** ajuste de dicionário pela TI.

## 9. Checklist de liberação para produção
- [ ] Pré-requisitos da seção 2 conferidos (P01 e P02).
- [ ] Mapa "situação → evento" aprovado pelo fiscal (seção 6), com os eventos que a empresa vai usar de fato.
- [ ] Evidências R10a–R10e (e R10f, se aplicável) em homologação.
- [ ] Ambiente de eventos mudado para produção **só** depois do aceite, e conferido.
- [ ] Rotina de acompanhamento definida: quem olha o Monitor e com que frequência (controle **T08**: sem pendência no prazo).
- [ ] Usuários treinados neste manual.

## 10. Volta atrás
- **Evento enviado com erro:** cancelar (110001) e incluir o correto.
- **Envio em produção indevido durante os testes:** cancelar os eventos enviados e voltar o ambiente para homologação; registrar o ocorrido com o fiscal.
- **Smart Schedule ou TSS com problema:** os eventos ficam em "Solicitado" e são transmitidos quando o serviço voltar. Não incluir de novo, para não duplicar.

## 11. Papéis
| Atividade | Consultoria | Fiscal-chave | Usuário fiscal/faturamento | TI |
|---|---|---|---|---|
| Ambiente (TAF, tabelas, menu, Smart Schedule, TSS, ambiente de eventos) | C | I | — | **R/A** |
| Decidir o evento de cada situação | C | **A/R** | I | — |
| Incluir e enviar eventos | C (treina) | A | **R** | — |
| Corrigir falhas e cancelar | C | A | **R** | C |
| Acompanhar pendências (T08) | C | **A** | R | — |

## 12. Tabelas, campos e referências
| Tabela | Conteúdo |
|---|---|
| T7A, T7B, T7C, T7E | Eventos da reforma (cabeçalho, itens e complementos) |
| T7D | Log de processamento dos eventos |
| T7I | Lotes |
| C20 / C30 / C35 | Nota, itens e tributos no TAF (`C20_CHVELE`, `C20_UF`, `C35_CODTRI`) |
| SPED150 (TSS) | Fila de transmissão dos eventos e status |
| `MV_SPEDURL` | Endereço do TSS |

**Fontes** (lidas em 03/12/2026, por meio de material de terceiro que as cita; conferir direto antes de validar):
- TDN – [Monitor de Eventos – TAF – P12](https://tdn.totvs.com/display/public/TAF/Monitor+de+Eventos+-+TAF+-+P12) (versão de 17/07/2026).
- Nota Técnica NF-e 2025.002 – RTC, versão 1.53 (out/2026), item 8 – Eventos.
- Estudos internos: `taf-como-funciona.md` (seções 2, 7 e 9), `reforma-jornada-riscos-armadilhas.md` (A05, A60–A69).

## Histórico
| Versão | Data | O que mudou |
|---|---|---|
| 1.0 | 2026-12-03 | Criação no modelo-padrão; ainda não validado em ambiente |
