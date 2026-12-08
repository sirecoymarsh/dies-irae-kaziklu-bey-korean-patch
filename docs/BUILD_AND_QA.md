# 빌드 및 QA 근거

## Steam 빌드 3591793 대응

공식 Steam 콘텐츠의 설치 목록은 AppID `1011990`, Depot `1011991`, manifest `6950303369722063182`입니다. 아홉 파일의 SHA-256이 기존 영문판과 일치합니다. Steam용 `steam_api.dll`은 227,616바이트입니다. 두 판본은 각각의 원본 파일 목록·크기·해시를 대조한 뒤 같은 한국어 파일을 설치합니다. [Steam 배포 파일 목록](https://steamdb.info/depot/1011991/apps/)

실제 Steam 설치 파일을 복사해 Windows PowerShell 5.1에서 설치·검증·제거를 시험했습니다. 게임 폴더의 파일 수가 10개에서 11개가 되었다가 제거 후 10개로 돌아왔고 원본 전체의 SHA-256이 일치했습니다. 이전 버전의 설치·백업 기록도 새 검증·제거 스크립트로 확인했습니다. [검증 기록](../manifests/steam_compat_validation.json)

## 기존 1.0.2 릴리스

- 버전: `1.0.2`
- asset: `Dies_irae_Kaziklu_Bey_KR_1.0.2.zip`
- 크기: 22,413,427 bytes
- SHA-256: `B05E2819A96AEC288000C4261E875969124711A6E457191A20B74AACF75610A5`
- 상태: `approved-for-release`

ZIP 및 게임 payload는 GitHub Release asset 전용이며 worktree에는 추적하지 않습니다.

## payload 결박

| 역할 | 파일 | 크기 | SHA-256 |
|---|---|---:|---|
| 한국어 Malie overlay | `files/data3.dat` | 23,725,056 | `8AE1A0A900BD8BE87B59BA32B1FDF1137C77576B112FA8B3E2B4A18026A4A69E` |
| 저장 경로 TITLE 수정 | `files/malie.ini` | 2,880 | `6F46E60A92B92FA36DBAE7962D0848C6A8EDA5132818AD1481CE03A1D054AD70` |

원본 `malie.ini`은 2,882 bytes, SHA-256 `ADE7C6BCBD11B741F7FEA34EAFFB48E7E4375AFF73F2D2354907206B3F129712`입니다.

## UI v8 검증

- overlay: 1,417 files
- A/B deterministic archive build: PASS
- 양쪽 독립 disk reopen: PASS
- 조절 막대 복원 대상: 18/18 DZI
- 대상 사각형 내부: 원본 palette index exact
- 대상 사각형 외부: 사용자 승인 v7 byte/pixel exact
- 타이틀·공통 메뉴·저장/불러오기·인물명·용어집 수정 불변: PASS

## 설치기 QA

- original baseline: 12/12 size/SHA 결박
- payload: 2/2 size/SHA 결박
- Windows PowerShell 5.1 synthetic: 10/10 PASS
- install → verify → uninstall exact lifecycle: PASS
- wrong baseline, double install, payload/live/backup/state tamper: fail-close PASS
- deterministic ZIP rebuild and exact entry bytes: PASS
- payload 내 EXE/DLL/MSI: 0
- 원본 `malie.exe` 및 `data.dat` 교체: 0

권위 결과는 `manifests/release_manifest.json`, `manifests/package_tree_manifest.json`, `manifests/malie_ini_patch_manifest.json`, `manifests/synthetic_test_report.json`에 결박돼 있습니다.
