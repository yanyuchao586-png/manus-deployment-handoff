param(
  [string]$ProjectRoot = (Get-Location).Path,
  [string]$PackageName = "project-manus-package",
  [string]$OutputDirectory = ""
)

$ErrorActionPreference = "Stop"

$root = Resolve-Path -LiteralPath $ProjectRoot
if ([string]::IsNullOrWhiteSpace($OutputDirectory)) {
  $OutputDirectory = $root.Path
}

$output = Resolve-Path -LiteralPath $OutputDirectory
$bundleRoot = Join-Path $output.Path "$PackageName-folder"
$projectDir = Join-Path $bundleRoot $PackageName
$zipPath = Join-Path $output.Path "$PackageName.zip"

$excludeNames = @(
  ".git",
  ".publish",
  ".cache",
  ".vite",
  "node_modules",
  "dist",
  "build",
  "coverage",
  "zip-test-extract",
  "manus-deployment-package"
)

$excludeFiles = @(
  ".env",
  "*.log",
  "*.zip"
)

function Assert-Inside($path, $parent) {
  $resolvedPath = Resolve-Path -LiteralPath $path
  $resolvedParent = Resolve-Path -LiteralPath $parent
  if (-not $resolvedPath.Path.StartsWith($resolvedParent.Path)) {
    throw "Refusing to operate outside intended directory: $($resolvedPath.Path)"
  }
}

if (Test-Path -LiteralPath $bundleRoot) {
  Assert-Inside $bundleRoot $output.Path
  Remove-Item -LiteralPath $bundleRoot -Recurse -Force
}

if (Test-Path -LiteralPath $zipPath) {
  Assert-Inside $zipPath $output.Path
  Remove-Item -LiteralPath $zipPath -Force
}

New-Item -ItemType Directory -Path $projectDir | Out-Null

Get-ChildItem -LiteralPath $root.Path -Force | ForEach-Object {
  if ($_.FullName -eq $bundleRoot -or $_.FullName -eq $zipPath) { return }
  if ($_.FullName.StartsWith($bundleRoot)) { return }
  if ($excludeNames -contains $_.Name) { return }
  foreach ($pattern in $excludeFiles) {
    if ($_.Name -like $pattern) { return }
  }
  Copy-Item -LiteralPath $_.FullName -Destination $projectDir -Recurse -Force
}

Compress-Archive -LiteralPath $projectDir -DestinationPath $zipPath -CompressionLevel Optimal

$testDir = Join-Path $output.Path "$PackageName-zip-test"
if (Test-Path -LiteralPath $testDir) {
  Assert-Inside $testDir $output.Path
  Remove-Item -LiteralPath $testDir -Recurse -Force
}
Expand-Archive -LiteralPath $zipPath -DestinationPath $testDir -Force
Remove-Item -LiteralPath $testDir -Recurse -Force

Get-Item -LiteralPath $zipPath | Select-Object FullName,Length,LastWriteTime
