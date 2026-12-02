<#
.SYNOPSIS
  Gera, a partir de metodo\catalogo.json (fonte única), o portal interativo (portal.html) e o mapa em
  texto (MAPA.md), e valida as referências: estudos, ferramentas e skills citados precisam existir.

.EXAMPLE
  C:\TOTVS\metodo\gerar_portal.ps1
#>
$ErrorActionPreference = 'Stop'
$base   = Split-Path -Parent $MyInvocation.MyCommand.Path     # C:\TOTVS\metodo
$raiz   = Split-Path -Parent $base                            # C:\TOTVS
$json   = Get-Content (Join-Path $base 'catalogo.json') -Raw -Encoding UTF8
$cat    = $json | ConvertFrom-Json
$utf8   = New-Object System.Text.UTF8Encoding($false)

# ---------- validação ----------
$problemas = New-Object System.Collections.Generic.List[string]
$skillsDir = Join-Path $raiz '.claude\skills'
$skillsOk  = @(Get-ChildItem $skillsDir -Directory | Where-Object { Test-Path (Join-Path $_.FullName 'SKILL.md') } | ForEach-Object Name)
function Test-Arq($ref, $onde) {
  $arq = ($ref -split '#')[0]
  if (-not (Test-Path (Join-Path $raiz $arq))) { $problemas.Add("Arquivo inexistente: $arq  ($onde)") }
}
function Test-Skill($s, $onde) { if ($skillsOk -notcontains $s) { $problemas.Add("Skill inexistente: $s  ($onde)") } }
foreach ($t in $cat.temas) {
  foreach ($s in @($t.estudos)) { if ($s) { Test-Arq $s $t.nome } }
  foreach ($s in @($t.skills))  { if ($s) { Test-Skill $s $t.nome } }
  foreach ($e in $t.etapas) {
    $onde = "$($t.nome) › $($e.nome)"
    foreach ($s in @($e.ler))    { if ($s) { Test-Arq $s $onde } }
    foreach ($s in @($e.skills)) { if ($s) { Test-Skill $s $onde } }
    foreach ($x in @($e.executar)) {
      if ($x) { foreach ($m in [regex]::Matches($x.cmd, 'C:\\TOTVS\\[^\s"]+\.(ps1|sql)')) { if (-not (Test-Path $m.Value)) { $problemas.Add("Ferramenta inexistente: $($m.Value)  ($onde)") } } }
    }
  }
}

# ---------- portal.html ----------
$tpl = Get-Content (Join-Path $base 'portal_template.html') -Raw -Encoding UTF8
$jsonSeguro = $json -replace '</', '<\/'
[IO.File]::WriteAllText((Join-Path $base 'portal.html'), $tpl.Replace('__CATALOGO__', $jsonSeguro), $utf8)

# ---------- MAPA.md ----------
$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine("# $($cat.titulo)")
[void]$sb.AppendLine('')
[void]$sb.AppendLine("Versão $($cat.versao) · **gerado a partir de `metodo/catalogo.json`: não editar à mão** (edite o catálogo e rode `metodo\gerar_portal.ps1`).")
[void]$sb.AppendLine('')
[void]$sb.AppendLine('Portal interativo: abrir `metodo/portal.html` no navegador (busca, etapas, variáveis e cópia de comandos e prompts).')
[void]$sb.AppendLine('')
[void]$sb.AppendLine('## Regras gerais')
foreach ($r in $cat.regras) { [void]$sb.AppendLine("- $r") }
[void]$sb.AppendLine('')
[void]$sb.AppendLine('## Temas')
foreach ($t in $cat.temas) { [void]$sb.AppendLine("- $($t.icone) [$($t.nome)](#$($t.id)): $($t.resumo)") }
foreach ($t in $cat.temas) {
  [void]$sb.AppendLine('')
  [void]$sb.AppendLine("<a id=""$($t.id)""></a>")
  [void]$sb.AppendLine("## $($t.icone) $($t.nome)")
  [void]$sb.AppendLine('')
  [void]$sb.AppendLine($t.resumo)
  if (@($t.estudos).Count) { [void]$sb.AppendLine(''); [void]$sb.AppendLine('**Estudos:** ' + ((@($t.estudos) | ForEach-Object { "[$(Split-Path $_ -Leaf)](../$_)" }) -join ' · ')) }
  if (@($t.skills).Count)  { [void]$sb.AppendLine(''); [void]$sb.AppendLine('**Skills:** ' + ((@($t.skills) | ForEach-Object { "``$_``" }) -join ', ')) }
  [void]$sb.AppendLine('')
  [void]$sb.AppendLine('| # | Etapa | Objetivo | Ler | Executar | Entregáveis |')
  [void]$sb.AppendLine('|---|---|---|---|---|---|')
  $i = 0
  foreach ($e in $t.etapas) {
    $i++
    $ler = (@($e.ler) | Where-Object { $_ } | ForEach-Object { $a = ($_ -split '#'); "[$(Split-Path $a[0] -Leaf)](../$_)" }) -join '<br>'
    $exe = (@($e.executar) | Where-Object { $_ } | ForEach-Object { $_.desc }) -join '<br>'
    $ent = (@($e.entregaveis) | Where-Object { $_ }) -join '<br>'
    $obj = ($e.objetivo -replace '\|', '/')
    [void]$sb.AppendLine("| $i | **$($e.nome)** | $obj | $ler | $exe | $ent |")
  }
}
[IO.File]::WriteAllText((Join-Path $base 'MAPA.md'), $sb.ToString(), $utf8)

# ---------- resumo ----------
$nEt = ($cat.temas | ForEach-Object { @($_.etapas).Count } | Measure-Object -Sum).Sum
$nEx = ($cat.temas | ForEach-Object { $_.etapas | ForEach-Object { @($_.executar | Where-Object { $_ }).Count } } | Measure-Object -Sum).Sum
Write-Host "Temas: $(@($cat.temas).Count) · etapas: $nEt · comandos: $nEx"
Write-Host "Gerado: $(Join-Path $base 'portal.html')"
Write-Host "Gerado: $(Join-Path $base 'MAPA.md')"
if ($problemas.Count) { Write-Host "`nREFERÊNCIAS COM PROBLEMA ($($problemas.Count)):" -ForegroundColor Yellow; $problemas | ForEach-Object { Write-Host " - $_" -ForegroundColor Yellow } }
else { Write-Host 'Todas as referências (estudos, ferramentas, skills) existem.' -ForegroundColor Green }
