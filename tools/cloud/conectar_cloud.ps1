<#
.SYNOPSIS
  Conexão com ambientes Protheus em cloud (TOTVS Cloud ou outro provedor), um perfil por ambiente.

.DESCRIPTION
  Perfis (sem senha):  C:\TOTVS\cloud\perfis\<perfil>.json   (fora do git; modelo: perfil_exemplo.json)
  Senhas:              %APPDATA%\protheus-cloud\<nome>.cred.xml   criptografadas pelo Windows (DPAPI):
                       só o seu usuário, nesta máquina, consegue abrir. Nunca vão para o git nem para o chat.
  Logs dos testes:     C:\TOTVS\cloud\logs\   (sem senha)

  Ações:
    Listar      lista os perfis cadastrados
    Credencial  grava a senha do Protheus e/ou do banco (VOCÊ digita, no seu terminal)
    Testar      DNS + portas + SmartClient HTML + REST + banco (se habilitado; só leitura)
    Abrir       abre o SmartClient HTML no navegador
    TDS         mostra os dados para cadastrar o servidor no VS Code (TDS), pela tela "Add Server"
    Resumo      mostra o perfil (sem senha) e as regras de alteração do ambiente

.EXAMPLE
  .\conectar_cloud.ps1 -Acao Listar
  .\conectar_cloud.ps1 -Perfil cliente-x-homolog -Acao Credencial
  .\conectar_cloud.ps1 -Perfil cliente-x-homolog -Acao Testar
#>
param(
  [ValidateSet('Listar','Credencial','Testar','Abrir','TDS','Resumo')]
  [string]$Acao = 'Listar',
  [string]$Perfil,
  [string]$PastaPerfis = 'C:\TOTVS\cloud\perfis',
  [string]$PastaLogs   = 'C:\TOTVS\cloud\logs'
)

$ErrorActionPreference = 'Stop'
$PastaCred = Join-Path $env:APPDATA 'protheus-cloud'
New-Item -ItemType Directory -Force $PastaPerfis, $PastaLogs, $PastaCred | Out-Null

function Get-Perfil([string]$nome) {
  if (-not $nome) { throw 'Informe -Perfil <nome>. Use -Acao Listar para ver os perfis.' }
  if ($nome -notmatch '^[\w\.-]+$') { throw "Nome de perfil inválido: $nome" }
  $arq = Join-Path $PastaPerfis "$nome.json"
  if (-not (Test-Path $arq)) { throw "Perfil não encontrado: $arq (copie o perfil_exemplo.json e preencha)" }
  $p = Get-Content $arq -Raw -Encoding UTF8 | ConvertFrom-Json
  if ((Get-Content $arq -Raw) -match '(?i)"(senha|password|pwd|psw)"\s*:') { throw "O perfil $arq contém campo de senha. Remova: senha só via -Acao Credencial." }
  return $p
}
function Get-ArqCred([string]$nome) { Join-Path $PastaCred "$nome.cred.xml" }
function Get-Cred([string]$nome) {
  $arq = Get-ArqCred $nome
  if (-not (Test-Path $arq)) { return $null }
  return Import-Clixml $arq   # PSCredential; a senha só é decifrada para este usuário nesta máquina
}
function Write-Log($p, [System.Collections.Generic.List[object]]$res) {
  $arq = Join-Path $PastaLogs ("{0}_{1}.log" -f $p.perfil, (Get-Date -Format 'yyyyMMdd_HHmmss'))
  $res | Format-Table -AutoSize | Out-String -Width 200 | Set-Content $arq -Encoding UTF8
  Write-Host "`nLog: $arq"
}
function Test-Porta([string]$h, [int]$porta) {
  try {
    $c = New-Object System.Net.Sockets.TcpClient
    $t = $c.BeginConnect($h, $porta, $null, $null)
    $ok = $t.AsyncWaitHandle.WaitOne(5000) -and $c.Connected
    $c.Close(); return $ok
  } catch { return $false }
}
function Test-Http([string]$url) {
  try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor [Net.SecurityProtocolType]::Tls11
    $r = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 15 -MaximumRedirection 3
    return "HTTP $($r.StatusCode)"
  } catch {
    $resp = $_.Exception.Response
    if ($resp) { return "HTTP $([int]$resp.StatusCode)" }   # 401/403 = serviço no ar, pedindo autenticação
    return "FALHA: $($_.Exception.Message)"
  }
}
function Get-HostDaUrl([string]$url) { try { ([Uri]$url).Host } catch { '' } }
function Get-PortaDaUrl([string]$url) { try { ([Uri]$url).Port } catch { 0 } }

switch ($Acao) {

  'Listar' {
    $arqs = Get-ChildItem $PastaPerfis -Filter '*.json' -ErrorAction SilentlyContinue
    if (-not $arqs) { Write-Host "Nenhum perfil em $PastaPerfis. Copie tools\cloud\perfil_exemplo.json para lá e preencha."; break }
    foreach ($a in $arqs) {
      $p = Get-Content $a.FullName -Raw -Encoding UTF8 | ConvertFrom-Json
      $cp = if (Test-Path (Get-ArqCred $p.credenciais.protheus)) { 'sim' } else { 'não' }
      $cb = if ($p.banco.habilitado) { if (Test-Path (Get-ArqCred $p.credenciais.banco)) { 'sim' } else { 'não' } } else { '-' }
      "{0,-28} {1,-25} {2,-13} senha Protheus: {3,-4} senha banco: {4}" -f $p.perfil, $p.cliente, $p.tipoAmbiente, $cp, $cb
    }
  }

  'Credencial' {
    $p = Get-Perfil $Perfil
    Write-Host "Gravando credenciais do perfil $($p.perfil) ($($p.cliente) - $($p.tipoAmbiente))."
    Write-Host 'A janela pede usuário e senha. A senha fica criptografada para o seu usuário do Windows.'
    $c = Get-Credential -Message "Protheus - $($p.cliente) ($($p.tipoAmbiente))"
    if ($c) { $c | Export-Clixml (Get-ArqCred $p.credenciais.protheus); Write-Host 'Credencial do Protheus gravada.' }
    if ($p.banco.habilitado -and $p.banco.autenticacao -eq 'SQL') {
      $cb = Get-Credential -Message "Banco (somente leitura) - $($p.cliente) ($($p.tipoAmbiente))"
      if ($cb) { $cb | Export-Clixml (Get-ArqCred $p.credenciais.banco); Write-Host 'Credencial do banco gravada.' }
    }
  }

  'Testar' {
    $p = Get-Perfil $Perfil
    $res = New-Object System.Collections.Generic.List[object]
    function Add-R($item, $alvo, $resultado, $ok) { $res.Add([pscustomobject]@{ item=$item; alvo=$alvo; resultado=$resultado; ok=$(if($ok){'OK'}else{'FALHA'}) }) }

    if ($p.vpn.necessaria) { Write-Host "Este ambiente exige VPN ($($p.vpn.cliente)). Confirme que está conectado." -ForegroundColor Yellow }

    # 1. DNS
    $hosts = @(@($p.appServer.host, (Get-HostDaUrl $p.smartclientHtml), (Get-HostDaUrl $p.rest.url), $(if ($p.banco.habilitado) { ($p.banco.servidor -split '\\')[0] })) |
               Where-Object { $_ } | Select-Object -Unique)
    foreach ($h in $hosts) {
      try { $ip = ([System.Net.Dns]::GetHostAddresses($h) | Select-Object -First 1).IPAddressToString; Add-R 'DNS' $h $ip $true }
      catch { Add-R 'DNS' $h 'não resolve' $false }
    }
    # 2. Portas
    function Add-Porta($item, $h, $pt) { $ok = Test-Porta $h ([int]$pt); Add-R $item "${h}:$pt" $(if ($ok) { 'aberta' } else { 'fechada / sem resposta' }) $ok }
    if ($p.appServer.host) { Add-Porta 'Porta AppServer (TDS/SmartClient)' $p.appServer.host $p.appServer.porta }
    if ($p.smartclientHtml) { Add-Porta 'Porta SmartClient HTML' (Get-HostDaUrl $p.smartclientHtml) (Get-PortaDaUrl $p.smartclientHtml) }
    if ($p.rest.url) { Add-Porta 'Porta REST' (Get-HostDaUrl $p.rest.url) (Get-PortaDaUrl $p.rest.url) }
    if ($p.banco.habilitado -and $p.banco.servidor -and [int]$p.banco.porta -gt 0) { Add-Porta 'Porta banco' (($p.banco.servidor -split '\\')[0]) $p.banco.porta }
    # 3. HTTP (serviço respondendo; 401/403 também prova que está no ar)
    if ($p.smartclientHtml) { $s = Test-Http $p.smartclientHtml; Add-R 'SmartClient HTML' $p.smartclientHtml $s ($s -match '^HTTP (2|3|401|403)') }
    if ($p.rest.url) { $u = $p.rest.url.TrimEnd('/') + $(if ($p.rest.testePath) { $p.rest.testePath } else { '/' }); $s = Test-Http $u; Add-R 'REST' $u $s ($s -match '^HTTP (2|3|401|403|404)') }
    # 4. Banco (só leitura: SELECT de versão e de contagem do dicionário)
    if ($p.banco.habilitado) {
      try {
        # porta 0/vazia = usa a configuração padrão do servidor (instância nomeada, porta dinâmica, memória compartilhada)
        $srv = if ([int]$p.banco.porta -gt 0) { "$($p.banco.servidor),$($p.banco.porta)" } else { "$($p.banco.servidor)" }
        if ($p.banco.autenticacao -eq 'Windows') { $cs = "Server=$srv;Database=$($p.banco.banco);Integrated Security=True;ApplicationIntent=ReadOnly;Connect Timeout=10;Application Name=conectar_cloud" }
        else {
          $cb = Get-Cred $p.credenciais.banco
          if (-not $cb) { throw "sem credencial do banco: rode -Acao Credencial" }
          $cs = "Server=$srv;Database=$($p.banco.banco);User ID=$($cb.UserName);Password=$($cb.GetNetworkCredential().Password);ApplicationIntent=ReadOnly;Connect Timeout=10;Application Name=conectar_cloud"
        }
        $cn = New-Object System.Data.SqlClient.SqlConnection($cs); $cn.Open()
        $cmd = $cn.CreateCommand(); $cmd.CommandText = "SELECT CAST(SERVERPROPERTY('ProductVersion') AS varchar(30))"; $ver = $cmd.ExecuteScalar()
        $sx2 = "SX2$($p.empresa.sufixoTabelas)"
        $cmd.CommandText = "SELECT CASE WHEN OBJECT_ID('$sx2') IS NULL THEN -1 ELSE (SELECT COUNT(*) FROM $sx2) END"; $n = $cmd.ExecuteScalar()
        $cn.Close(); $cs = $null
        Add-R 'Banco (leitura)' "$($p.banco.servidor)/$($p.banco.banco)" "SQL $ver; $sx2 = $(if ($n -lt 0) { 'não existe (conferir sufixo)' } else { "$n tabelas" })" ($n -ge 0)
      } catch { Add-R 'Banco (leitura)' "$($p.banco.servidor)/$($p.banco.banco)" "FALHA: $($_.Exception.Message)" $false }
    } else { Add-R 'Banco' '-' 'acesso direto não habilitado neste ambiente' $true }
    # 5. Credencial Protheus presente
    Add-R 'Credencial Protheus' $p.credenciais.protheus $(if (Test-Path (Get-ArqCred $p.credenciais.protheus)) { 'gravada' } else { 'não gravada (rode -Acao Credencial)' }) (Test-Path (Get-ArqCred $p.credenciais.protheus))

    $res | Format-Table -AutoSize | Out-String -Width 200 | Write-Host
    Write-Log $p $res
  }

  'Abrir' {
    $p = Get-Perfil $Perfil
    if (-not $p.smartclientHtml) { throw 'Perfil sem smartclientHtml.' }
    Write-Host "Abrindo $($p.smartclientHtml) ($($p.cliente) - $($p.tipoAmbiente))"
    Start-Process $p.smartclientHtml
  }

  'TDS' {
    $p = Get-Perfil $Perfil
    Write-Host "Cadastre no VS Code (TOTVS > Servidores > Add Server). Não edite o servers.json à mão."
    [pscustomobject]@{
      'Nome do servidor' = $p.perfil
      'Tipo'             = 'Protheus'
      'Endereço'         = $p.appServer.host
      'Porta'            = $p.appServer.porta
      'Conexão segura'   = $p.appServer.secure
      'Ambiente'         = $p.appServer.ambiente
      'Build esperado'   = $p.appServer.build
    } | Format-List | Out-String | Write-Host
    Write-Host 'Na conexão, o TDS pede usuário e senha: digite você, na janela do VS Code.'
    if (-not $p.regras.permiteCompilar) { Write-Host 'ATENÇÃO: este perfil NÃO permite compilar. Use só para consulta e debug autorizado.' -ForegroundColor Yellow }
  }

  'Resumo' {
    $p = Get-Perfil $Perfil
    $p | ConvertTo-Json -Depth 5 | Write-Host
    Write-Host ("`nAlterações: escrita={0} compilar={1} patch={2} | aprovação: {3}" -f $p.regras.permiteEscrita, $p.regras.permiteCompilar, $p.regras.permiteAplicarPatch, $p.regras.contatoAprovacao)
  }
}
