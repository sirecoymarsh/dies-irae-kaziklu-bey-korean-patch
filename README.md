# Dies irae: Interview with Kaziklu Bey 한국어 패치

*Dies irae ~Interview with Kaziklu Bey~* 영문판(Steam 정식판 AppID `1011990` 및 기존 영문판)용 비공식 한국어 패치입니다.

[최신 패치 다운로드 (GitHub 릴리즈 페이지)](https://github.com/sirecoymarsh/dies-irae-kaziklu-bey-korean-patch/releases)

> **1.0.4 개편 안내**: 1.0.3의 Windows PowerShell 5.1 설치기(`install_ko.ps1:4` `$PSScriptRoot` 빈 경로 오류)와 불필요한 해시 잠금을 전면 제거하고, **딱 2개 파일(`data3.dat`, `malie.ini`)만 게임 폴더에 복사하는 단순 복사판**으로 전환했습니다. 번역·UI 데이터는 이미 검증된 1.0.2/1.0.3과 바이트 단위로 100% 동일합니다.

## 설치 방법 (3초 복사 · Steam / 비-Steam 공통)

1. 게임을 종료합니다.
   - **Steam 사용자**: Steam 라이브러리에서 게임 우클릭 → **관리 → 로컬 파일 탐색**으로 게임 폴더를 엽니다.
2. [GitHub 릴리즈 페이지](https://github.com/sirecoymarsh/dies-irae-kaziklu-bey-korean-patch/releases)에서 최신 패치 파일을 내려받아 압축을 풉니다.
3. 압축을 푼 폴더 안의 **파일 2개만 게임 폴더에 복사해 덮어씁니다**:
   - `data3.dat` — 한국어 시나리오·UI·글꼴 오버레이
   - `malie.ini` — 한국어 Windows 저장 폴더 생성 오류를 막는 `TITLE` 물결표(`～` → `~`) 교정
4. 평소처럼 Steam(또는 `malie.exe`)에서 게임을 실행합니다. *(원본 `malie.exe`와 `data.dat`, `steam_api.dll`은 전혀 건드리지 않습니다.)*

## 원본 복원 방법

- **Steam 사용자**:
  1. 게임 폴더에서 `data3.dat`만 삭제합니다.
  2. Steam 라이브러리 → **속성 → 설치된 파일 → 게임 파일 무결성 검사**를 실행하면 `malie.ini`가 즉시 원본으로 복원됩니다.
- **비-Steam 사용자**:
  - 덮어쓰기 전에 기존 `malie.ini`를 백업해 두셨다가, `data3.dat`를 삭제하고 원본 `malie.ini`를 되돌리면 됩니다.

## 주요 반영 사항

- 전체 시나리오 한국어화 및 헬가→빌헬름 친밀한 누나 말투 교정
- 로트 슈피네·리자 브렌나 등 인명 교정
- 타이틀 메뉴, 설정, 저장/불러오기, 용어집, 음성 설정 등 이미지 기반 UI 교정
- 용어집 목록은 `융합형·구현형·전개형·특수형`, 본문은 정식 명칭 `인기융합형·무장구현형·사상전개형·특수발현형` 유지
- 활성/비활성/마우스 오버 상태의 크기·정렬·영문 잔재 교정
- 사운드·텍스트·음성 설정 조절 막대는 원본 픽셀을 보존하도록 복원
- 저장 폴더 생성 오류를 막기 위한 `malie.ini` `TITLE` 물결표 교정
- **1.0.4**: Windows PowerShell 5.1 설치기 오류(`$PSScriptRoot`) 및 해시 잠금 제거 → 2파일 단순 복사 배포

## 배포 파일 무결성 (1.0.4)

- `data3.dat`: `23,725,056` bytes / SHA-256 `8AE1A0A900BD8BE87B59BA32B1FDF1137C77576B112FA8B3E2B4A18026A4A69E`
- `malie.ini`: `2,880` bytes / SHA-256 `6F46E60A92B92FA36DBAE7962D0848C6A8EDA5132818AD1481CE03A1D054AD70`

ZIP과 게임 데이터는 GitHub **Release 자산으로만** 배포하며, 원본 게임 파일·실행 파일·DLL은 포함하지 않습니다.
