param([ValidateSet('bachelor-thesis', 'master-thesis', 'report', 'expose', 'all')][string]$Kind = 'all')
$ErrorActionPreference = 'Stop'
if (-not (Get-Command typst -ErrorAction SilentlyContinue)) {
    throw 'Install Typst 0.15 or newer and ensure typst is on PATH.'
}
$templateRoot = $PSScriptRoot
$outputDirectory = Join-Path $templateRoot 'build'
New-Item -ItemType Directory -Force -Path $outputDirectory | Out-Null
$kinds = if ($Kind -eq 'all') { @('bachelor-thesis', 'master-thesis', 'report', 'expose') } else { @($Kind) }
foreach ($documentKind in $kinds) {
    $source = Join-Path $templateRoot "examples/$documentKind/main.typ"
    $destination = Join-Path $outputDirectory "$documentKind.pdf"
    & typst compile --root $templateRoot $source $destination
    if ($LASTEXITCODE -ne 0) { throw "Compilation failed: $documentKind" }
    Write-Output "Built $destination"
}
