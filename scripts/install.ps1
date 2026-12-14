$ErrorActionPreference = "Stop"

$PluginName = "antigravity-zh-cn"
$SourceRoot = Split-Path -Parent $PSScriptRoot
$TargetDir  = Join-Path $HOME ".gemini\config\plugins\$PluginName"

Write-Host "Installing $PluginName to $TargetDir ..." -ForegroundColor Cyan

if (Test-Path $TargetDir) {
    Remove-Item -Recurse -Force $TargetDir
}
New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null

$ItemsToCopy = @("plugin.json", "README.md", "LICENSE", "assets", "rules", "skills")
foreach ($Item in $ItemsToCopy) {
    $SrcPath = Join-Path $SourceRoot $Item
    if (Test-Path $SrcPath) {
        Copy-Item -Recurse -Force $SrcPath (Join-Path $TargetDir $Item)
    }
}

Write-Host "Successfully installed Antigravity 简体中文助手 ($PluginName)!" -ForegroundColor Green
Write-Host "Open Antigravity -> Customizations -> Installed to verify it is enabled." -ForegroundColor Gray
