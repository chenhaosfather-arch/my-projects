param(
    [string]$Name = "",
    [string]$Proxy = ""
)

$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = Split-Path -Parent $scriptDir
$configPath = Join-Path $repoRoot "projects.json"

if (-not (Test-Path $configPath)) {
    throw "未找到 projects.json: $configPath"
}

$config = Get-Content -Path $configPath -Raw -Encoding UTF8 | ConvertFrom-Json
$targetRoot = [System.IO.Path]::GetFullPath((Join-Path $repoRoot $config.targetRoot))

if (-not (Test-Path $targetRoot)) {
    New-Item -ItemType Directory -Force -Path $targetRoot | Out-Null
}

if ($Proxy) {
    $env:HTTP_PROXY = $Proxy
    $env:HTTPS_PROXY = $Proxy
    Write-Host "使用代理: $Proxy" -ForegroundColor Cyan
}

$items = @($config.projects | Where-Object {
    if ($Name) { $_.name -eq $Name } else { $_.enabled -eq $true }
})

if ($items.Count -eq 0) {
    Write-Host "没有匹配到需要处理的项目。" -ForegroundColor Yellow
    exit 0
}

foreach ($item in $items) {
    $dest = Join-Path $targetRoot $item.name
    if (Test-Path (Join-Path $dest ".git")) {
        Write-Host "`n[更新] $($item.name) -> $dest" -ForegroundColor Green
        git -C $dest pull --ff-only
    } elseif (Test-Path $dest) {
        Write-Host "`n[跳过] 目录已存在但不是 Git 仓库: $dest" -ForegroundColor Yellow
    } else {
        Write-Host "`n[克隆] $($item.name) -> $dest" -ForegroundColor Green
        git clone $item.repo $dest
    }
}

Write-Host "`n全部处理完成。" -ForegroundColor Cyan
