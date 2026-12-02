<#
.SYNOPSIS
  Gera, a partir do dicionário (SX2/SX3) de uma base Protheus, os layouts de carga de dados:
  - <ALIAS>_dicionario.csv : ficha de cada campo (tipo, tamanho, obrigatoriedade, opções, consulta F3,
                             validação, inicializador), para o cliente e a consultoria preencherem certo.
  - <ALIAS>_modelo_essencial.csv : planilha vazia com obrigatórios + campos de browse (o dia a dia).
  - <ALIAS>_modelo_completo.csv  : planilha vazia com todos os campos reais (na ordem do dicionário).
                             Os dois viram o arquivo do MILE (a ordem das colunas = ordem do layout).
  - LEIA-ME.txt            : resumo da geração.

  SOMENTE LEITURA no banco. Os arquivos gerados contêm só metadados do dicionário (nenhum dado de negócio).

.EXAMPLE
  .\gerar_layout.ps1 -Tabelas SA1,SA2,SB1,CT1 -Saida C:\TOTVS\migracao\layouts
  .\gerar_layout.ps1 -Sufixo 010 -Servidor SRVSQL -Banco P12 -Tabelas SA1 -Saida D:\carga\layouts -IncluirVirtuais

.NOTES
  Obrigatório = X3_OBRIGAT marcado OU campo da chave única (X2_UNICO). O campo FILIAL nunca vai para o
  arquivo de carga (o MILE usa a filial corrente) e por isso fica fora do modelo.
#>
param(
  [Parameter(Mandatory)][string[]]$Tabelas,
  [Parameter(Mandatory)][string]$Saida,
  [string]$Sufixo   = '990',
  [string]$Servidor = 'localhost',
  [string]$Banco    = 'TOTVS',
  [switch]$IncluirVirtuais
)

$ErrorActionPreference = 'Stop'
if ($Sufixo -notmatch '^\d{2,3}$') { throw "Sufixo inválido: $Sufixo (ex.: 990, 010)" }
$Tabelas = $Tabelas | ForEach-Object { $_.Trim().ToUpper() } | Where-Object { $_ }
foreach ($t in $Tabelas) { if ($t -notmatch '^[A-Z0-9]{3}$') { throw "Alias inválido: $t (use 3 caracteres, ex.: SA1)" } }
New-Item -ItemType Directory -Force $Saida | Out-Null

$cn = New-Object System.Data.SqlClient.SqlConnection("Server=$Servidor;Database=$Banco;Integrated Security=True;Application Name=gerar_layout")
$cn.Open()

function Invoke-Consulta([string]$sql, [hashtable]$p) {
  $cmd = $cn.CreateCommand(); $cmd.CommandText = $sql; $cmd.CommandTimeout = 120
  foreach ($k in $p.Keys) { [void]$cmd.Parameters.AddWithValue($k, $p[$k]) }
  $dt = New-Object System.Data.DataTable
  (New-Object System.Data.SqlClient.SqlDataAdapter($cmd)).Fill($dt) | Out-Null
  return ,$dt
}
function Limpar($v) { if ($v -is [DBNull] -or $null -eq $v) { '' } else { (([string]$v).Trim() -replace '[\r\n]+', ' ') -replace ';', ' | ' } }

$sx2 = "SX2$Sufixo"; $sx3 = "SX3$Sufixo"

# Campos recomendados (boas práticas de implantação) que entram no modelo essencial além dos obrigatórios
# e dos de browse. Só entram se existirem no dicionário da base.
$Recomendados = @{
  'SA1' = 'A1_PESSOA A1_TIPO A1_CGC A1_COD A1_LOJA A1_NOME A1_NREDUZ A1_END A1_BAIRRO A1_EST A1_COD_MUN A1_MUN A1_CEP A1_INSCR A1_INSCRM A1_EMAIL A1_DDD A1_TEL A1_NATUREZ A1_CONTA A1_COND A1_TPESSOA A1_SIMPNAC A1_RECISS A1_RECINSS A1_RECIRRF A1_RECPIS A1_RECCOFI A1_RECCSLL A1_ABATIMP A1_LC A1_RISCO'
  'SA2' = 'A2_TIPO A2_CGC A2_COD A2_LOJA A2_NOME A2_NREDUZ A2_END A2_BAIRRO A2_EST A2_COD_MUN A2_MUN A2_CEP A2_INSCR A2_INSCRM A2_EMAIL A2_DDD A2_TEL A2_NATUREZ A2_CONTA A2_COND A2_BANCO A2_AGENCIA A2_NUMCON A2_SIMPNAC A2_RECISS A2_RECINSS A2_CALCIRF A2_RECPIS A2_RECCOFI A2_RECCSLL'
  'SB1' = 'B1_COD B1_DESC B1_TIPO B1_UM B1_LOCPAD B1_GRUPO B1_POSIPI B1_ORIGEM B1_CONTA B1_TE B1_TS B1_CODISS B1_TRIBMUN B1_ALIQISS B1_IRRF B1_INSS B1_PIS B1_COFINS B1_CSLL B1_GRTRIB'
  'SE1' = 'E1_PREFIXO E1_NUM E1_PARCELA E1_TIPO E1_NATUREZ E1_CLIENTE E1_LOJA E1_EMISSAO E1_VENCTO E1_VENCREA E1_VALOR E1_SALDO E1_HIST E1_PORTADO E1_CCUSTO'
  'SE2' = 'E2_PREFIXO E2_NUM E2_PARCELA E2_TIPO E2_NATUREZ E2_FORNECE E2_LOJA E2_EMISSAO E2_VENCTO E2_VENCREA E2_VALOR E2_SALDO E2_HIST E2_CCUSTO'
  'SN1' = 'N1_CBASE N1_ITEM N1_DESCRIC N1_GRUPO N1_AQUISIC N1_QUANTD N1_CHAPA N1_VLAQUIS N1_FORNEC N1_LOJA N1_NFISCAL N1_NSERIE N1_LOCAL N1_STATUS N1_TPDEPR N1_PATRIM'
  'SN3' = 'N3_CBASE N3_ITEM N3_TIPO N3_HISTOR N3_CCONTAB N3_CDEPREC N3_CCDEPR N3_CUSTBEM N3_DINDEPR N3_VORIG1 N3_TXDEPR1 N3_VRDACM1'
  'CT1' = 'CT1_CONTA CT1_DESC01 CT1_CLASSE CT1_NORMAL CT1_CTASUP CT1_RES CT1_BLOQ CT1_CCOBRG CT1_NTSPED'
  'CTT' = 'CTT_CUSTO CTT_DESC01 CTT_CLASSE CTT_BLOQ CTT_CCSUP'
  'SED' = 'ED_CODIGO ED_DESCRIC ED_TIPO ED_COND ED_CONTA ED_CALCIRF ED_CALCISS ED_CALCPIS ED_CALCCOF ED_CALCCSL ED_CALCINS'
  'CN9' = 'CN9_NUMERO CN9_REVISA CN9_DTINIC CN9_DTFIM CN9_VLINI CN9_VLATU CN9_CONDPG CN9_TPCTO CN9_ESPCTR CN9_INDICE CN9_DTREAJ CN9_PERI'
  'SB5' = 'B5_COD B5_CEME B5_NBS B5_TPESOC B5_INDCPRB B5_DESCSER B5_INSSPAT'
  'F2Q' = 'F2Q_PRODUT F2Q_TPSERV F2Q_NATREN'
  'SF4' = 'F4_CODIGO F4_TIPO F4_TEXTO F4_CF F4_FINALID F4_DUPLIC F4_ESTOQUE F4_ISS F4_LFISS F4_CSTISS F4_RETISS F4_NATOPNF F4_PISCOF F4_PISCRED F4_CSTPIS F4_CSTCOF F4_GRPNATR F4_CINSS F4_ATUATF'
  'CVD' = 'CVD_CONTA CVD_CODPLA CVD_CTAREF'
}

# Para que serve cada campo nas integrações e obrigações (vira a coluna "integracoes" da ficha e
# também faz o campo entrar no modelo essencial). Base: simulação de prontidão (simular_obrigacoes.sql).
$Integracao = @{
  'A1_CGC'='NF-e/NFS-e; SPED 0150; Reinf; TAF participante'; 'A1_NOME'='NF-e/NFS-e; SPED 0150'; 'A1_END'='NF-e/NFS-e; SPED 0150'
  'A1_BAIRRO'='NF-e/NFS-e; SPED 0150'; 'A1_COMPLEM'='NF-e/NFS-e; SPED 0150'; 'A1_COD_MUN'='NF-e/NFS-e; SPED 0150 (IBGE)'
  'A1_EST'='NF-e/NFS-e; SPED 0150; apuração por UF'; 'A1_CEP'='NF-e/NFS-e'; 'A1_CODPAIS'='NF-e; SPED 0150 (país Bacen)'
  'A1_INSCR'='NF-e; SPED 0150'; 'A1_CONTRIB'='NF-e (indicador IE do destinatário); DIFAL'; 'A1_INSCRM'='NFS-e (tomador)'
  'A1_EMAIL'='Envio de XML/DANFE/NFS-e e boleto'; 'A1_SUFRAMA'='NF-e; SPED 0150'; 'A1_SIMPNAC'='Retenções; NFS-e'
  'A1_RECISS'='NFS-e (ISS retido); Livros'; 'A1_RECINSS'='Retenção INSS; Reinf R-2020'; 'A1_RECIRRF'='Retenção IR; Reinf'
  'A1_RECPIS'='Retenção PIS; EFD-Contrib.'; 'A1_RECCOFI'='Retenção COFINS; EFD-Contrib.'; 'A1_RECCSLL'='Retenção CSLL'
  'A1_ABATIMP'='Retenções no título'; 'A1_NATUREZ'='Financeiro; Reinf R-4000 (via natureza)'; 'A1_CONTA'='Contabilização; ECD'
  'A2_CGC'='SPED 0150; Reinf R-2010/R-4020; TAF participante'; 'A2_NOME'='SPED 0150'; 'A2_COD_MUN'='SPED 0150 (IBGE)'
  'A2_CODPAIS'='SPED 0150 (país Bacen)'; 'A2_INSCR'='SPED 0150'; 'A2_CONTRIB'='SPED; apuração'; 'A2_SIMPNAC'='Retenções; Reinf'
  'A2_RECINSS'='Retenção INSS; Reinf R-2010'; 'A2_CALCIRF'='Retenção IR; Reinf R-4020'; 'A2_RECPIS'='Retenção PIS; Reinf R-4020'
  'A2_RECCOFI'='Retenção COFINS; Reinf R-4020'; 'A2_RECCSLL'='Retenção CSLL; Reinf R-4020'; 'A2_CPRB'='Reinf (CPRB)'
  'A2_RECISS'='ISS retido na entrada'; 'A2_NATUREZ'='Financeiro; Reinf R-4000 (via natureza)'; 'A2_CONTA'='Contabilização; ECD'
  'A2_BANCO'='Pagamento CNAB'; 'A2_AGENCIA'='Pagamento CNAB'; 'A2_NUMCON'='Pagamento CNAB'
  'B1_DESC'='SPED 0200; NF-e/NFS-e'; 'B1_UM'='SPED 0200; NF-e'; 'B1_TIPO'='SPED 0200 (tipo do item)'; 'B1_POSIPI'='NF-e; SPED 0200 (NCM)'
  'B1_EX_NCM'='NF-e; SPED 0200'; 'B1_CEST'='NF-e (ST)'; 'B1_ORIGEM'='NF-e; ICMS'; 'B1_CODISS'='NFS-e; SPED 0200 (LC 116)'
  'B1_TRIBMUN'='NFS-e (tributação municipal)'; 'B1_ALIQISS'='NFS-e; Livros ISS'; 'B1_INSS'='Retenção INSS; Reinf R-2010/R-2020'
  'B1_IRRF'='Retenção IR'; 'B1_PIS'='Retenção PIS'; 'B1_COFINS'='Retenção COFINS'; 'B1_CSLL'='Retenção CSLL'
  'B1_GRPNATR'='EFD-Contrib. (natureza da receita)'; 'B1_GRTRIB'='Exceções fiscais'; 'B1_CONTA'='Contabilização; ECD'; 'B1_TS'='TES padrão de saída'
  'B5_NBS'='NFS-e nacional; reforma CBS/IBS'; 'B5_TPESOC'='Reinf R-2010/R-2020 (tipo de serviço)'; 'B5_INDCPRB'='Reinf (CPRB)'
  'F2Q_TPSERV'='Reinf R-2010/R-2020 (tipo de serviço)'; 'F2Q_NATREN'='Reinf R-4000 (natureza de rendimento)'
  'ED_NATREN'='Reinf R-4010/R-4020 (natureza de rendimento)'; 'ED_CSTPIS'='EFD-Contrib.'; 'ED_CSTCOF'='EFD-Contrib.'
  'ED_CODRET'='DCTFWeb/darf (código de retenção)'; 'ED_CALCIRF'='Retenção IR'; 'ED_CALCINS'='Retenção INSS'; 'ED_CONTA'='Contabilização'
  'F4_CF'='NF-e/NFS-e (CFOP)'; 'F4_DUPLIC'='Financeiro; TAF (participante)'; 'F4_ISS'='NFS-e; Livros ISS'; 'F4_CSTISS'='NFS-e'
  'F4_RETISS'='NFS-e (ISS retido)'; 'F4_NATOPNF'='NFS-e (natureza da operação)'; 'F4_CSTPIS'='EFD-Contrib.'; 'F4_CSTCOF'='EFD-Contrib.'
  'F4_GRPNATR'='EFD-Contrib. (natureza da receita)'; 'F4_CINSS'='Retenção INSS; Reinf'; 'F4_LFISS'='Livros ISS'
  'CT1_NTSPED'='ECD/ECF (natureza da conta)'; 'CT1_CTASUP'='ECD (hierarquia)'; 'CT1_CLASSE'='ECD'; 'CVD_CTAREF'='ECD/ECF (conta referencial)'
  'CTT_CUSTO'='ECD (I100)'; 'CTT_DESC01'='ECD (I100)'
}
$utf8Bom = New-Object System.Text.UTF8Encoding($true)
$ansi    = [System.Text.Encoding]::GetEncoding(1252)
$resumo = New-Object System.Collections.Generic.List[string]
$resumo.Add("Layouts gerados em $(Get-Date -Format 'dd/MM/yyyy HH:mm') a partir de $Servidor/$Banco, dicionário $sx2/$sx3.")
$resumo.Add("Obrigatório = X3_OBRIGAT marcado ou campo da chave única. FILIAL fica fora do modelo (o MILE usa a filial corrente).")
$resumo.Add('')
$resumo.Add('PADRÃO DOS ARQUIVOS DE CARGA (preencher os modelos assim):')
$resumo.Add(' - Separador ";" (o ";" não pode aparecer dentro dos dados: remover de endereços e descrições).')
$resumo.Add(' - Salvar em ANSI / Windows-1252 (no Excel: "CSV (separado por vírgulas)" em PT-BR gera ";"). Nunca UTF-8 com BOM.')
$resumo.Add(' - CR+LF no fim da linha; no máximo 1022 caracteres por linha (limite do MILE).')
$resumo.Add(' - 1ª linha = cabeçalho com os nomes dos campos; no MILE, processar a partir da linha 2.')
$resumo.Add(' - Datas AAAAMMDD; decimais com vírgula e sem milhar; CNPJ/CPF/CEP só dígitos; códigos como TEXTO (zeros à esquerda).')
$resumo.Add(' - Nome: <onda>_<tabela>_<assunto>_<AAAAMMDD>_v<nn>.csv  (ex.: O2_SA1_clientes_20261201_v03.csv). Um arquivo por objeto.')
$resumo.Add('')

foreach ($t in $Tabelas) {
  $tab = Invoke-Consulta "SELECT RTRIM(X2_NOME) nome, RTRIM(X2_UNICO) unico, X2_MODO modo, X2_MODOUN modoun, X2_MODOEMP modoemp, RTRIM(X2_ARQUIVO) arquivo FROM $sx2 WHERE D_E_L_E_T_=' ' AND RTRIM(X2_CHAVE)=@t" @{ '@t' = $t }
  if ($tab.Rows.Count -eq 0) { $resumo.Add("$t : NÃO EXISTE no $sx2"); continue }
  $r2 = $tab.Rows[0]
  $chave = @((Limpar $r2.unico) -split '\+' | ForEach-Object { ($_ -replace '^(DTOS|STR|DESCEND)\(|[\),\d\s]+$', '').Trim() } | Where-Object { $_ })

  $filtroCtx = if ($IncluirVirtuais) { '' } else { " AND X3_CONTEXT <> 'V'" }
  $campos = Invoke-Consulta @"
SELECT RTRIM(X3_ORDEM) ordem, RTRIM(X3_CAMPO) campo, RTRIM(X3_TITULO) titulo, RTRIM(X3_DESCRIC) descricao,
       X3_TIPO tipo, CAST(X3_TAMANHO AS int) tamanho, CAST(X3_DECIMAL AS int) decimais,
       RTRIM(X3_OBRIGAT) obrigat, X3_CONTEXT contexto, RTRIM(X3_CBOX) opcoes, RTRIM(X3_F3) f3,
       RTRIM(X3_VALID) valid, RTRIM(X3_VLDUSER) vlduser, RTRIM(X3_RELACAO) inicializador,
       RTRIM(X3_PICTURE) picture, RTRIM(X3_WHEN) quando, X3_BROWSE nobrowse
  FROM $sx3 WHERE D_E_L_E_T_=' ' AND RTRIM(X3_ARQUIVO)=@t $filtroCtx
 ORDER BY X3_ORDEM
"@ @{ '@t' = $t }

  $recTab = @(); if ($Recomendados.ContainsKey($t)) { $recTab = $Recomendados[$t] -split '\s+' }
  $linhas = New-Object System.Collections.Generic.List[string]
  $linhas.Add('ordem;campo;titulo;descricao;tipo;tamanho;decimais;obrigatorio;chave_unica;essencial;integracoes;vai_no_arquivo;contexto;opcoes;consulta_f3;validacao;inicializador;mascara;editavel_quando')
  $cabecalho = New-Object System.Collections.Generic.List[string]
  $essencial = New-Object System.Collections.Generic.List[string]
  $nucleo    = New-Object System.Collections.Generic.List[string]   # obrigatórios + integração + recomendados (sem os "só browse")
  $tamCampo  = @{}
  $nObr = 0
  foreach ($c in $campos.Rows) {
    $campo = Limpar $c.campo
    $ehFilial = $campo -match '_FILIAL$'
    $ehChave = $chave -contains $campo
    $obr = ((Limpar $c.obrigat) -eq 'x') -or ($ehChave -and -not $ehFilial)
    $vai = -not $ehFilial -and ((Limpar $c.contexto) -ne 'V')
    if ($obr) { $nObr++ }
    $integ = if ($Integracao.ContainsKey($campo)) { $Integracao[$campo] -replace '\s*;\s*', ' | ' } else { '' }
    $ehEssencial = $obr -or ((Limpar $c.nobrowse) -eq 'S') -or ($recTab -contains $campo) -or ($integ -ne '')
    $ehNucleo = $obr -or ($recTab -contains $campo) -or ($integ -ne '')
    # tamanho máximo que o campo ocupa na linha de dados (decimais somam a vírgula)
    $tamCampo[$campo] = [int]$c.tamanho + $(if ([int]$c.decimais -gt 0) { 1 } else { 0 })
    if ($vai) {
      $cabecalho.Add($campo)
      if ($ehEssencial) { $essencial.Add($campo) }
      if ($ehNucleo)    { $nucleo.Add($campo) }
    }
    $valid = @((Limpar $c.valid), (Limpar $c.vlduser)) | Where-Object { $_ } | ForEach-Object { $_ }
    $linhas.Add(((Limpar $c.ordem), $campo, (Limpar $c.titulo), (Limpar $c.descricao), (Limpar $c.tipo), $c.tamanho, $c.decimais,
      $(if ($obr) { 'S' } else { '' }), $(if ($ehChave) { 'S' } else { '' }), $(if ($ehEssencial) { 'S' } else { '' }), $integ, $(if ($vai) { 'S' } else { 'N' }),
      $(if ((Limpar $c.contexto) -eq 'V') { 'Virtual' } else { 'Real' }), (Limpar $c.opcoes), (Limpar $c.f3),
      ($valid -join ' .AND. '), (Limpar $c.inicializador), (Limpar $c.picture), (Limpar $c.quando)) -join ';')
  }
  [IO.File]::WriteAllLines((Join-Path $Saida "${t}_dicionario.csv"), $linhas, $utf8Bom)
  # Modelos de carga em ANSI (Windows-1252) sem BOM: é o que o Protheus/MILE lê. BOM gruda lixo no 1º campo.
  [IO.File]::WriteAllText((Join-Path $Saida "${t}_modelo_completo.csv"), ($cabecalho -join ';') + "`r`n", $ansi)
  # O limite de 1022 caracteres do MILE vale para a LINHA DE DADOS: mede-se pela soma dos tamanhos + separadores.
  $maxLinha = { param($lista) if ($lista.Count -eq 0) { 0 } else { ($lista | ForEach-Object { $tamCampo[$_] } | Measure-Object -Sum).Sum + $lista.Count - 1 } }
  $avisoEss = ''
  if ((& $maxLinha $essencial) -gt 1022 -and $nucleo.Count -lt $essencial.Count) {
    $avisoEss = "   Modelo essencial de $t reduzido (tirados os campos que entravam só por estar no browse): a linha passaria de 1022 caracteres."
    $essencial = $nucleo
  }
  $maxEss = & $maxLinha $essencial
  [IO.File]::WriteAllText((Join-Path $Saida "${t}_modelo_essencial.csv"), ($essencial -join ';') + "`r`n", $ansi)
  $tamLinha = & $maxLinha $cabecalho
  $resumo.Add(("{0} - {1}: {2} campos ({3} obrigatórios, {4} no modelo essencial); chave única {5}; compartilhamento {6}/{7}/{8}; tabela física {9}" -f `
    $t, (Limpar $r2.nome), $campos.Rows.Count, $nObr, $essencial.Count, (Limpar $r2.unico), (Limpar $r2.modo), (Limpar $r2.modoun), (Limpar $r2.modoemp), (Limpar $r2.arquivo)))
  if ($avisoEss) { $resumo.Add($avisoEss) }
  $resumo.Add("   Linha de dados máxima: essencial $maxEss caracteres; completo $tamLinha (limite do MILE: 1022).")
  if ($maxEss -gt 1022) { $resumo.Add("   ATENÇÃO: mesmo o essencial de $t pode passar de 1022 caracteres com os campos cheios: dividir em duas cargas (chave + bloco 1; chave + bloco 2, com adapter MVC em alteração).") }
}
$cn.Close()
[IO.File]::WriteAllLines((Join-Path $Saida 'LEIA-ME.txt'), $resumo, $utf8Bom)
$resumo | ForEach-Object { Write-Host $_ }
Write-Host "`nArquivos em: $Saida"
