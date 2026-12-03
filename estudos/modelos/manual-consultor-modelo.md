# [Título: verbo + objeto. Ex.: "Configurar o RAD do IBS/CBS no Protheus"]

> **Modelo-padrão de manual do consultor (Protheus).** Copie este arquivo para `estudos/manuais/<tema>-<assunto>.md`, preencha e apague os textos entre colchetes.
> Regras de escrita:
> - frases curtas, voz ativa, português;
> - todo passo com caminho do menu + campo técnico + valor;
> - nada de dados reais de cliente (só o ambiente local ou exemplos fictícios).

| Controle | |
|---|---|
| Versão | [1.0] – [AAAA-MM-DD] |
| Autor / revisor | [nome] / [nome] |
| Release / expedição | [12.1.2510 – Backoffice dez/2026] |
| **Status de validação** | [ ] Só documentação (TDN) · [ ] Validado no ambiente local em [data] · [ ] Validado em cliente (sem identificar) |
| Tema / etapa do método | [tributos › Regra de cálculo e escrituração] (`metodo/catalogo.json`) |
| Testes e controles ligados | [R09, T03, T05] |

---

## 1. Visão geral
- **O que é** (2 a 4 frases) e **quando usar**.
- **Por que importa para o cliente**: o benefício ou o risco, num destaque.
- **Onde fica no Protheus**: rotinas, módulos e a carteira ou documento afetado (tabela).
- **Fluxograma** da lógica, em Mermaid ou imagem: entrada → decisões → resultados.

```mermaid
flowchart LR
  A[Documento] --> B[Regra] --> C{Decisão?}
  C -- Sim --> D[Resultado 1]
  C -- Não --> E[Resultado 2]
```

## 2. Pré-requisitos
Checklist do que precisa estar pronto **antes** de configurar:
- [ ] Pacote, patch ou expedição (qual e de quando)
- [ ] UPDDISTR
- [ ] Parâmetros (`MV_...`): conteúdo padrão × necessário
- [ ] Artefatos (AppServer, WebApp, PO-UI, LIB)
- [ ] Decisões do cliente já tomadas (quem decidiu)

Inclua uma consulta **só de leitura** que confere os pré-requisitos (sufixo e filial como variáveis).

## 3. Decisões antes de começar
Uma **tabela de decisão**: a escolha que muda vários campos de uma vez.

| Parâmetro / campo | Opção A | Opção B |
|---|---|---|
| [campo 1] | [valor] | [valor] |
| Resultado esperado | [efeito] | [efeito] |

**Quem decide:** [fiscal / financeiro do cliente]. A consultoria configura, mas não decide a tese.

## 4. Passo a passo – [cenário 1]
Contexto do cenário em uma frase.

1. **[Ação no imperativo].** Menu: `Módulo > Rotina > Ação`.
   - Campo `TAB_CAMPO`: **valor** (o motivo, se não for óbvio).
2. **[...]**
3. **Teste:** documento [rotina] com [dados fictícios]. Resultado esperado: [...].

## 5. Passo a passo – [cenário 2]
(Repetir a estrutura da seção 4. Um cenário por seção.)

## 6. Resultado esperado (exemplo numérico)
- Um exemplo com números fechados, que o consultor reproduz e confere.
- Uma tabela por combinação de cenário: valor do documento, títulos e lançamentos gerados, valores na baixa.

## 7. Evidências do teste
| ID | Cenário | Como evidenciar | Consulta / print | OK |
|---|---|---|---|---|
| [R09a] | [cenário] | [SE1/SE2, FKK...] | `tools/diagnostico/[arquivo].sql` [Q..] | [ ] |

## 8. Cuidados
> ⚠️ **Armadilha que o sistema não valida:** [o que acontece e como evitar].

- Limites da funcionalidade (o que não faz).
- Exceções conhecidas e como tratar.

## 9. Checklist de liberação para produção
- [ ] Pré-requisitos da seção 2
- [ ] Decisão da seção 3 registrada e aprovada por [quem]
- [ ] Testes da seção 7 com evidência
- [ ] Controles ligados (Audit Trail, acesso)
- [ ] Volta atrás da seção 10 conhecida

## 10. Volta atrás
O que fazer se der errado em produção:
- como desligar a configuração (ex.: tirar o vínculo, encerrar a vigência);
- como corrigir os documentos já gerados.

## 11. Papéis
| Atividade | Consultoria | Fiscal | Financeiro | TI |
|---|---|---|---|---|
| [decidir] | C | A/R | C | — |
| [configurar] | R | A | I | — |

## 12. Tabelas, campos e referências
| Tabela | Conteúdo | Campos usados |
|---|---|---|

**Fontes** (com a data da leitura): TDN, documentação TOTVS, estudos internos (`estudos/...`).
O Terminal de Informação não é acessado; só indicar o link.

## Histórico
| Versão | Data | O que mudou |
|---|---|---|
| 1.0 | [data] | Criação |
