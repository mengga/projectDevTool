# projectDevTool

새 Windows PC에 개발 환경(IntelliJ, JDK, Git 등)과 IntelliJ 플러그인을 한 번에 설치하기 위한 저장소입니다.

설치 파일 자체는 git에 넣지 않습니다. GitHub는 100MB가 넘는 파일을 받지 않고, IntelliJ 설치 파일은 1GB에 가깝기 때문입니다. 대신 **설치 명령(winget)** 과 **플러그인 ID 목록**을 관리합니다. 실행할 때마다 최신 버전을 받습니다.

## 구조

```
projectDevTool/
├─ README.md                   이 문서
├─ windows/
│  ├─ install-tools.ps1        winget으로 개발 도구 설치
│  └─ install-plugins.ps1      intellij/plugins.txt의 플러그인 설치
└─ intellij/
   ├─ plugins.txt              설치할 플러그인 ID 목록
   ├─ settings/                IntelliJ 설정 내보내기 파일(settings.zip) 보관
   └─ offline-plugins/         인터넷 없이 설치할 플러그인 .zip (필요한 것만)
```

## 사용 순서 (Windows)

PowerShell을 열고 저장소 폴더에서 실행합니다.

```powershell
# 0. 처음 한 번: 이 사용자에게 스크립트 실행 허용
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned

# 1. 개발 도구 설치 (IntelliJ, JDK, Git …)
.\windows\install-tools.ps1

# 2. IntelliJ를 한 번 실행했다가 끈 뒤, 플러그인 설치
.\windows\install-plugins.ps1
```

- 설치할 도구는 `windows/install-tools.ps1` 맨 위의 `$Tools` 목록에서 고칩니다. winget ID는 `winget search <이름>`으로 찾습니다.
- 설치할 플러그인은 `intellij/plugins.txt`에 한 줄에 하나씩 적습니다. ID는 [JetBrains Marketplace](https://plugins.jetbrains.com) 플러그인 페이지 아래쪽 **Plugin ID**에서 확인합니다.
- IntelliJ가 기본 위치에 없으면 `.\windows\install-plugins.ps1 -IdeaPath "D:\IntelliJ\bin\idea64.exe"`처럼 경로를 지정합니다.

## IntelliJ 설정 옮기기

- 내보내기: IntelliJ **File → Manage IDE Settings → Export Settings…** → `intellij/settings/settings.zip`으로 저장
- 가져오기: **File → Manage IDE Settings → Import Settings…** → 같은 파일 선택
- JetBrains 계정의 **Settings Sync**를 쓰면 이 파일 없이도 PC 간에 동기화됩니다.

## 오프라인 플러그인

인터넷이 안 되는 PC용 플러그인만 `intellij/offline-plugins/`에 `.zip`으로 둡니다.

- 설치: IntelliJ **Settings → Plugins → ⚙ → Install Plugin from Disk…**
- 플러그인 파일은 특정 IntelliJ 버전 범위에서만 동작하므로, IntelliJ를 업데이트하면 다시 받아야 할 수 있습니다.
- 유료 플러그인은 라이선스상 재배포할 수 없으니 올리지 않습니다.

## 큰 파일이 꼭 필요할 때

오프라인 설치용 IntelliJ 설치 파일처럼 100MB가 넘는 파일은 git 대신 이 저장소의 **Releases**에 첨부합니다(파일당 최대 2GB). IntelliJ Ultimate 설치 파일은 JetBrains 약관상 재배포할 수 없으니 Community 버전만 올립니다.
