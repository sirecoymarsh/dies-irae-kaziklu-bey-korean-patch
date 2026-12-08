# Dies irae ~Interview with Kaziklu Bey~ 한국어 패치 1.0.3

Steam 영문판(AppID `1011990`, 빌드 `3591793`)과 1.0.2에서 지원한 영문판에 설치할 수 있습니다. 설치기가 판본을 자동으로 확인합니다.

## 주요 반영 사항

- 전체 시나리오 한국어화 및 헬가→빌헬름 친밀한 누나 말투 교정
- 로트 슈피네·리자 브렌나 등 인명 교정
- 타이틀, 설정, 저장/불러오기, 용어집, 음성 설정 등 이미지 UI 교정
- 용어집 목록을 `융합형·구현형·전개형·특수형`으로 정리하고 본문 정식 명칭 유지
- 설정 메뉴 활성/비활성 상태의 크기·정렬·영문 잔재 교정
- 사운드·텍스트·음성 설정의 조절 막대는 원본 픽셀을 보존
- 저장 폴더 생성 오류를 막기 위한 `malie.ini` TITLE 물결표 교정

## 설치

1. 게임을 종료하고 ZIP을 게임 폴더 밖에 풉니다.
2. Steam에서 게임의 **관리 → 로컬 파일 탐색**을 선택해 설치 경로를 확인합니다. 기존 영문판은 `malie.exe`가 있는 폴더를 사용합니다.
3. `install_ko.ps1`이 있는 폴더에서 PowerShell을 열고 다음 명령을 실행합니다. 예시 경로를 자신의 게임 폴더로 바꾸세요.

```powershell
$game = 'D:\SteamLibrary\steamapps\common\Dies irae ~Interview with Kaziklu Bey~'
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\install_ko.ps1 -GameDir $game
```

설치기는 `data3.dat`를 추가하고, 원래 `malie.ini`를 백업한 뒤 저장 경로를 수정한 설정 파일을 설치합니다. Steam의 실행 파일과 DLL은 원본을 사용합니다.

## 확인과 제거

위와 같은 PowerShell 창에서 실행합니다.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\verify_ko.ps1 -GameDir $game
```

원본 영문판으로 복원할 때는 다음 명령을 사용합니다.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\uninstall_ko.ps1 -GameDir $game
```

이미 1.0.2를 설치했다면 번역 데이터가 같으므로 계속 플레이할 수 있습니다. 1.0.3의 검증·제거 스크립트도 기존 설치 기록을 읽습니다. 한국어 데이터나 설정 파일이 손상되어 일반 제거를 할 수 없을 때는 같은 인자로 `force_restore_ko.ps1`을 실행합니다. 백업 폴더를 따로 지정한 경우 모든 명령에 같은 `-StateRoot`를 전달합니다.
