# install-tools.ps1 - winget으로 개발 도구를 설치합니다.
#
# 사용법:  .\windows\install-tools.ps1
# 설치할 도구는 아래 $Tools 목록에서 고칩니다. winget ID는 `winget search <이름>`으로 찾습니다.
# 이미 설치된 도구는 winget이 건너뜁니다.

$ErrorActionPreference = 'Stop'

$Tools = @(
    'JetBrains.IntelliJIDEA.Community'
    'EclipseAdoptium.Temurin.21.JDK'
    'Git.Git'
)

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Error 'winget을 찾을 수 없습니다. Microsoft Store에서 "앱 설치 관리자(App Installer)"를 설치한 뒤 다시 실행하세요.'
    exit 1
}

$failed = @()
foreach ($id in $Tools) {
    Write-Host "==> $id" -ForegroundColor Cyan
    winget install --id $id --exact --silent --accept-package-agreements --accept-source-agreements
    # winget은 "이미 설치됨"에도 0이 아닌 코드를 돌려줄 수 있어, 실패 목록만 모아 마지막에 알립니다.
    if ($LASTEXITCODE -ne 0) {
        $failed += $id
    }
}

Write-Host ''
if ($failed.Count -gt 0) {
    Write-Host "확인이 필요한 항목 (이미 설치돼 있으면 무시해도 됩니다): $($failed -join ', ')" -ForegroundColor Yellow
} else {
    Write-Host '모든 도구를 설치했습니다.' -ForegroundColor Green
}
