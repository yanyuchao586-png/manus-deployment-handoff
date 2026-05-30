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
  ".hg",
  ".svn",
  ".publish",
  ".cache",
  ".vite",
  ".next",
  ".nuxt",
  ".turbo",
  ".vercel",
  ".wrangler",
  ".netlify",
  "node_modules",
  "dist",
  "build",
  "out",
  "coverage",
  "zip-test-extract",
  "manus-deployment-package",
  "$PackageName-folder",
  "$PackageName-zip-test"
)

$excludeFiles = @(
  ".env",
  ".env.*",
  ".npmrc",
  ".yarnrc",
  ".pnpmrc",
  "*.log",
  "*.zip",
  "*.pem",
  "*.key",
  "*.p12",
  "*.pfx",
  "id_rsa",
  "id_ed25519",
  "*service-account*.json",
  "*firebase-adminsdk*.json",
  "*credentials*.json"
)

function Assert-Inside($path, $parent) {
  $resolvedPath = Resolve-Path -LiteralPath $path
  $resolvedParent = Resolve-Path -LiteralPath $parent
  $parentPrefix = $resolvedParent.Path.TrimEnd([System.IO.Path]::DirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar
  if ($resolvedPath.Path -ne $resolvedParent.Path -and -not $resolvedPath.Path.StartsWith($parentPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw "Refusing to operate outside intended directory: $($resolvedPath.Path)"
  }
}

function Should-Exclude($item) {
  if ($excludeNames -contains $item.Name) { return $true }
  foreach ($pattern in $excludeFiles) {
    if ($item.Name -like $pattern) { return $true }
  }
  return $false
}

function Copy-SafeTree($source, $destination) {
  $item = Get-Item -LiteralPath $source -Force
  if (Should-Exclude $item) { return }

  if ($item.PSIsContainer) {
    New-Item -ItemType Directory -Path $destination -Force | Out-Null
    Get-ChildItem -LiteralPath $item.FullName -Force | ForEach-Object {
      Copy-SafeTree $_.FullName (Join-Path $destination $_.Name)
    }
  } else {
    Copy-Item -LiteralPath $item.FullName -Destination $destination -Force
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
  Copy-SafeTree $_.FullName (Join-Path $projectDir $_.Name)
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
