---
name: ambiente-cloud
description: Conexão e trabalho em ambientes Protheus em cloud de clientes (TOTVS Cloud ou outro provedor). Use quando o Robson falar em ambiente cloud, TOTVS Cloud, conectar no cliente, perfil de ambiente, VPN, SmartClient HTML do cliente, TDS remoto, testar acesso, ou colar o prompt-padrão de início de trabalho em ambiente cloud.
---

# Ambientes cloud

Guia: `C:\TOTVS\estudos\conexao-ambientes-cloud.md` (ficha de dados, passo a passo, prompt-padrão).
Script: `C:\TOTVS\tools\cloud\conectar_cloud.ps1` · perfis em `C:\TOTVS\cloud\perfis\<perfil>.json` (fora do git).

## Como agir
1. Identificar o perfil. Se não existir, montar com o Robson a partir da ficha (Seção 2 do guia) e do `perfil_exemplo.json`. **Nunca colocar senha no perfil.**
2. Primeiro passo de toda sessão: `conectar_cloud.ps1 -Perfil <perfil> -Acao Testar`, e mostrar o resultado. Se o ambiente exigir VPN, pedir para o Robson conectar.
3. Credenciais: só o Robson grava, com `-Acao Credencial` no terminal dele. **Nunca pedir, ler, decifrar, exibir ou repassar senha.** Nunca rodar a ação Credencial por ele.
4. Respeitar `regras.permiteEscrita`, `permiteCompilar` e `permiteAplicarPatch` do perfil. Qualquer alteração, compilação, patch ou reinício só com a confirmação do Robson e a aprovação do responsável do cliente (`contatoAprovacao`).
5. Banco: somente leitura, com o sufixo do perfil (`empresa.sufixoTabelas`). Ferramentas de `C:\TOTVS\tools` com `-v SUF=<sufixo> FIL=<filial>`.
6. **Abrir o webapp: programa inicial sempre `SIGAMDI`** (nunca `FISA170` ou outra rotina; dá o erro "must be declared as main or user"). Conferir o ambiente no servidor (sem `_BOA`). Depois do login do Robson, abrir a rotina pelo menu ou pela busca.
7. TDS: usar `-Acao TDS` e orientar o cadastro pela tela *Add Server*; não editar o `servers.json`.

## Cuidados
- Produção: somente leitura salvo autorização formal; conferir o checklist da Seção 6 do guia.
- Dados e resultados do cliente não vão para os estudos nem para o git.
- Nunca usar o projeto `dashboard_totvs` nem as conexões dele.
