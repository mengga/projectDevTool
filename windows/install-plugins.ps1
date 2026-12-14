# install-plugins.ps1 - intellij/plugins.txt에 적힌 IntelliJ 플러그인을 설치합니다.
#
# 사용법:  .\windows\install-plugins.ps1
#          .\windows\install-plugins.ps1 -IdeaPath "D:\IntelliJ\bin\idea64.exe"
#
# IntelliJ가 켜져 있으면 설치가 되지 않으니 먼저 끄세요.
# 플러그인은 지금 IntelliJ 버전에 맞는 최신 버전을 마켓플레이스에서 받습니다.

param(
    [string]$IdeaPath
)

$ErrorActionPreference = 'Stop'

$listFile = Join-Path $PSScriptRoot '..\intellij\plugins.txt'
if (-not (Test-Path $listFile)) {
    Write-Error "플러그인 목록이 없습니다: $listFile"
    exit 1
}

# 주석(#)과 빈 줄을 뺀 플러그인 ID 목록
$plugins = @(Get-Content $listFile |
    ForEach-Object { ($_ -split '#')[0].Trim() } |
    Where-Object { $_ -ne '' })

if ($plugins.Count -eq 0) {
    Write-Host 'intellij\plugins.txt에 플러그인 ID가 없습니다. 한 줄에 하나씩 적은 뒤 다시 실행하세요.' -ForegroundColor Yellow
    exit 0
}

# idea64.exe 찾기: 지정한 경로 → 기본 설치 위치의 가장 최근 버전
if (-not $IdeaPath) {
    $candidates = @(
        "$env:ProgramFiles\JetBrains"
        "$env:LOCALAPPDATA\Programs"
    ) | Where-Object { Test-Path $_ } |
        ForEach-Object { Get-ChildItem $_ -Directory -Filter 'IntelliJ IDEA*' } |
        ForEach-Object { Join-Path $_.FullName 'bin\idea64.exe' } |
        Where-Object { Test-Path $_ } |
        Sort-Object { (Get-Item $_).LastWriteTime } -Descending
    $IdeaPath = $candidates | Select-Object -First 1
}

if (-not $IdeaPath -or -not (Test-Path $IdeaPath)) {
    Write-Error 'idea64.exe를 찾지 못했습니다. -IdeaPath "<설치 폴더>\bin\idea64.exe"로 경로를 지정하세요.'
    exit 1
}

if (Get-Process -Name 'idea64' -ErrorAction SilentlyContinue) {
    Write-Error 'IntelliJ가 실행 중입니다. IntelliJ를 끈 뒤 다시 실행하세요.'
    exit 1
}

Write-Host "IntelliJ: $IdeaPath" -ForegroundColor Cyan
Write-Host "플러그인 $($plugins.Count)개 설치: $($plugins -join ', ')" -ForegroundColor Cyan

& $IdeaPath installPlugins @plugins

Write-Host ''
Write-Host '완료되었습니다. IntelliJ를 다시 켜면 플러그인이 적용됩니다.' -ForegroundColor Green
