# harness bootstrap|sync|audit <proyecto>  — Windows PowerShell 5.1+
param([Parameter(Mandatory)][ValidateSet('bootstrap','sync','audit')][string]$Cmd,
      [Parameter(Mandatory)][string]$Dest)
$ErrorActionPreference = 'Stop'
$Seed = Join-Path (Split-Path $PSScriptRoot -Parent) 'seed'
function Get-SeedFiles { Get-ChildItem $Seed -Recurse -File -Force | ForEach-Object { $_.FullName.Substring($Seed.Length + 1) } }
function New-GenCopy {
  $rules = Get-Content (Join-Path $Dest '.agents\AGENTS.md') -Raw -Encoding UTF8
  "<!-- ARCHIVO GENERADO desde .agents/AGENTS.md por harness. NO EDITAR: se pisa. -->`n$rules" |
    Set-Content (Join-Path $Dest 'AGENTS.md') -Encoding UTF8
}
switch ($Cmd) {
  'bootstrap' {
    if ((Test-Path $Dest) -and (Get-ChildItem $Dest -Force)) { throw "$Dest ya existe y no esta vacio. Usa 'sync'." }
    New-Item -ItemType Directory -Force $Dest | Out-Null
    Get-ChildItem $Seed -Force | ForEach-Object { Copy-Item $_.FullName $Dest -Recurse -Force }
    New-GenCopy; "Proyecto creado en $Dest. Siguiente: harness.ps1 audit $Dest"
  }
  'sync' {
    if (-not (Test-Path $Dest)) { throw "$Dest no existe. Usa 'bootstrap'." }
    $n = 0
    foreach ($f in Get-SeedFiles) { $t = Join-Path $Dest $f
      if (-not (Test-Path $t)) { New-Item -ItemType Directory -Force (Split-Path $t) | Out-Null; Copy-Item (Join-Path $Seed $f) $t; "  + $f"; $n++ } }
    New-GenCopy; "Sync: $n archivo(s) nuevo(s); lo personalizado no se toco."
  }
  'audit' {
    "Auditoria de $Dest - $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
    $base = (Resolve-Path $Dest).Path
    $miss = 0; foreach ($f in Get-SeedFiles) { if (-not (Test-Path (Join-Path $Dest $f))) { "  FALTA   $f"; $miss++ } }
    $todo = 0
    Get-ChildItem $Dest -Recurse -File -Force -Filter *.md | Where-Object { $_.FullName -notmatch '\\(\.git|node_modules)\\' } | ForEach-Object {
      $c = (Select-String -Path $_.FullName -Pattern 'TODO' -AllMatches | Measure-Object).Count
      if ($c) { "  TODO x$c  $($_.FullName.Substring($base.Length + 1))"; $todo += $c } }
    $lf = Join-Path $Dest '.agents\memory\LECCIONES.md'
    $lec = if (Test-Path $lf) { (Select-String $lf -Pattern '^- Cuando' | Measure-Object).Count } else { 0 }
    $hl = Join-Path $Dest '.agents\hooks.log'
    $log = if (Test-Path $hl) { (Get-Content $hl | Measure-Object).Count } else { 0 }
    "Resumen: faltan=$miss  TODO=$todo  lecciones=$lec  lineas_hooks.log=$log"
    if ($miss -eq 0 -and $todo -eq 0) { 'ESTADO: completo' } else { 'ESTADO: incompleto' }
  }
}
