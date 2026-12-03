---
name: metodo
description: Navegação do método de implantação/revitalização Protheus por tema e etapa. Use quando o Robson disser em que tema ou etapa está ("estamos no diagnóstico", "fase de testes do O2C", "etapa de layouts", "próximo passo do projeto", "o que fazer agora no cliente X"), pedir o roteiro de um tema, o que ler/executar/entregar numa etapa, ou mencionar o portal/catálogo do método.
---

# Método por tema e etapa

Fonte única: `C:\TOTVS\metodo\catalogo.json` (temas → etapas → objetivo, ler, executar, skills, entregáveis, prompt).
Visões geradas: `C:\TOTVS\metodo\portal.html` (interativo) e `C:\TOTVS\metodo\MAPA.md`.

## Como agir
1. Identificar **tema** e **etapa** pelo que o Robson disse. Se não estiver claro, mostrar os temas (ou as etapas do tema) do catálogo e perguntar.
2. Ler no `catalogo.json` a etapa correspondente e responder com:
   - o objetivo;
   - o que ler, abrindo a seção indicada do estudo antes de resumir;
   - o que executar, com os comandos já preenchidos com cliente, perfil, servidor, banco, sufixo e filial informados;
   - as skills a acionar;
   - os entregáveis;
   - o prompt sugerido, quando houver.
3. Executar ferramentas só com o perfil e as regras do ambiente: somente leitura; em cloud, seguir a skill `ambiente-cloud`.
4. Ao terminar uma etapa, indicar a próxima etapa do tema e o que ela pede.

## Manuais do consultor (padrão de documentação)
Todo passo a passo ou procedimento novo segue o modelo `C:\TOTVS\estudos\modelos\manual-consultor-modelo.md`.
1. Copiar o modelo para `estudos/manuais/<tema>-<assunto>.md`, com `<tema>` igual ao `id` do tema no catálogo (ex.: `tributos-rad-ibs-cbs.md`).
2. Preencher as 12 seções:
   - controle, com o **status de validação**;
   - visão geral com fluxograma;
   - pré-requisitos com SQL só de leitura;
   - decisão;
   - passo a passo por cenário (menu + campo + valor);
   - exemplo numérico;
   - evidências com os IDs de teste (R.., F.., S..);
   - cuidados;
   - checklist de produção;
   - volta atrás;
   - papéis;
   - tabelas e fontes com a data da leitura.
3. Marcar "Validado no ambiente local" só depois de executar o passo a passo no laboratório. Ao validar, subir a versão e registrar no histórico.
4. Incluir o manual no `ler` da etapa correspondente do `catalogo.json` e rodar `gerar_portal.ps1`.
5. Ao responder sobre uma etapa que tenha manual, usar o manual como roteiro principal e informar o status de validação dele.

Manuais existentes (ambos só documentação):
- `estudos/manuais/tributos-rad-ibs-cbs.md`: RAD do IBS/CBS;
- `estudos/manuais/taf-monitor-eventos-reforma.md`: Monitor de Eventos da reforma, TAFA635.

## Manutenção do catálogo
- Novo estudo, ferramenta, skill ou etapa: editar **só** o `catalogo.json` e rodar `C:\TOTVS\metodo\gerar_portal.ps1`. Ele regera o portal e o mapa e **valida** se todos os arquivos, ferramentas e skills citados existem.
- Nunca editar `portal.html` nem `MAPA.md` à mão (são gerados). O visual do portal fica em `portal_template.html`.
- Para ver o portal com os links funcionando: `.claude\launch.json` (configuração "portal-metodo") serve `C:\TOTVS` em `http://127.0.0.1:8765/metodo/portal.html`.

## Cuidados
- As regras gerais do catálogo valem sempre (ambiente local, sem dados reais no git, sem senhas, confirmação antes de alterar).
