# Priority

> 📘 원문 번역본: [Priority — 원문 충실 번역](../../docs-full-ko/PsychBasic/Priority.md)

- **원문 URL**: https://psychtoolbox.org/docs/Priority
- **확인 날짜**: 2026-12-22
- **번역 범위**: 공식 `Priority` 문서 전체 요약·재구성 (호출 문법, 실시간 스케줄링 개념, OS X·Windows·Linux별 우선순위 단계·제약·주의사항). 참고: 원문 하단 경로는 `Psychtoolbox/PsychPriority/Priority.m`이며, OS X의 `newPriority` 최대 허용값과 최신 OS 변경 사항은 원문 미기재(`미확인`).

## 개요

`Priority`는 스크립트의 실행 우선순위를 조회하거나 `newPriority` 값으로 설정합니다. `newPriority`를 `0`보다 크게 설정하면 비실시간(non-realtime)에서 **실시간(realtime) 스케줄링**으로 전환되어, 다른 실행 중인 앱이나 시스템 프로세스가 스크립트 타이밍에 간섭할 가능성과 강도를 줄여 줍니다.

```matlab
oldPriority = Priority([newPriority]);
```

- `Priority()`는 좋은 타이밍을 확보하기 위한 한 단계일 뿐 전부가 아니며, 컴퓨터·하드웨어 설정 등 다양한 요인이 타이밍에 영향을 미칩니다(`PsychDocumentation` 하위 폴더와 Psychtoolbox Wiki 참고).
- 다른 조건이 같다면 **Linux**가 기본 상태에서 가장 우수한 타이밍을 제공하고 추가 튜닝 옵션도 많으며, **Mac OSX**가 두 번째로 좋은 선택지라고 안내합니다.

## 운영체제별 동작 및 주의사항

### macOS (원문 표기: OS X)
- 원문 그대로: OS 9나 Windows와 달리 OS X에서 높은 우선순위를 설정해도 `keybaord`와 하드 드라이브 같은 컴퓨터의 중요 부분이 비활성화되지 않습니다.
- **[역주]** 원문에 `"keybaord"`(`keyboard`의 오타)가 있습니다.
- 내부적으로 MEX 함수 `MachSetPriority`를 호출합니다. OS 중립적이고 단순한 제어에는 `Priority`를, 복잡하고 세밀한 OS 전용 제어에는 `MachSetPriority`를 사용합니다.
- **CPU 사용량 제한과 강등**: 우선순위가 `0`보다 클 때는 지정한 한도 안으로 MATLAB의 CPU 사용을 제한해야 하며, 이를 지키지 않으면 OS X가 MATLAB을 우선순위 `0`으로 강등합니다. 인자 없이 `Priority`를 호출해 강등 여부를 확인할 수 있습니다.
- **CPU 시간을 양보하는 2가지 방법**:
  1. `WaitSecs` 호출: 지정 기간 동안 메인 MATLAB 스레드를 슬립시킴.
  2. `Screen('Flip', ...)` 호출: 다음 비디오 블랭킹 구간(수직 귀선(vertical retrace) 대기 구간)까지 메인 MATLAB 스레드를 슬립시킴.
- **보장 CPU 시간 계산식**: 원문 그대로 우선순위 값은 MATLAB에 100% CPU 시간이 `guranteed`되는 비디오 프레임 주기의 비율에 해당합니다.
  ```matlab
  GuaranteedCPUtimePerFramePeriod = priority/10 * framePeriod
  ```
  - **[역주]** 원문에 `"guranteed"`(`guaranteed`의 오타)가 있습니다.
- 주사율(refresh rate)이 다른 다중 디스플레이가 연결되어 있으면 `Priority`는 가장 짧은 프레임 주기(`framePeriod`)를 기준으로 선택합니다.
- **강등 임계값**: 원문 그대로 Mach 커널이 우선순위 회수를 `decices`하는 정확한 임계값은 알려져 있지 않으나(`not known`), Jaguar Mach 커널에서는 CPU 사용률 `100%` 상태가 `2.5`초 지속되면 설정 시 요청한 CPU 시간과 `indepent`하게 우선순위가 회수되는 것이 관찰되었습니다.
  - **[역주]** 원문에 `"decices"`(`decides`의 오타)와 `"indepent"`(`independent`의 오타)가 있습니다.
- **설정 순서 주의**: 우선순위를 먼저 올린 뒤 비디오 모드(주사율(refresh rate))를 변경하면 기존 `framePeriod`가 실제 주기와 맞지 않게 됩니다. 따라서 비디오 모드를 변경한 **이후**에 우선순위를 설정해야 합니다.

### Windows
- Windows 버전 `Priority`(및 `Rush`)는 **프로세스 우선순위 3단계**를 제공합니다.

| 단계 | 명칭 | 비고 |
|---|---|---|
| `0` | 일반 우선순위 (`normal priority level`) | 기본 모드 |
| `1` | 높음 우선순위 (`high priority level`) | 일반적인 권장 상한 |
| `2` | 실시간 우선순위 (`real time priority level`) | 키보드 차단 등 위험 주의 |

- 스레드 우선순위와 결합해 Psychtoolbox 스레드의 절대 우선순위를 결정하며, 스레드는 라운드 로빈(round robin) 방식으로 실행되어 상위 우선순위 스레드가 준비 상태가 아닐 때만 하위 스레드가 CPU 시간을 얻습니다.
- 실시간 우선순위(`2`)가 어떤 작업을 선점하는지 체계적 테스트는 이루어지지 않았으나 키보드 입력을 차단하는 것으로 보입니다(예: 우선순위 `2`에서 CLUT 애니메이션 실행 중에는 `Ctrl-Alt-Delete` 강제 종료가 동작하지 않음).
- 원문 그대로: 다만 키보드 입력은 여전히 메시지 큐로 전달되므로 `GetChar`나 `GetClicks`가 우선순위 레벨에서 함께 호출되면 계속 동작합니다(`"if they are also called at priority level"` 직후 문장이 끝남).
- **[역주]** 원문 웹 페이지(`https://psychtoolbox.org/docs/Priority`)에서 원문의 `2.`가 HTML 변환 중 빈 순서 목록(`<ol><li></li></ol>`)으로 잘못 파싱되어 문장 끝 숫자 `2`가 누락되었습니다. 원래 의미는 "우선순위 레벨 **2**에서 함께 호출되면"입니다.
- 자신이 정확히 무엇을 하는지 알지 못한다면 일반적으로 **`1`보다 높은 우선순위는 선택하지 않는 것**이 좋습니다.

### Linux
- 원문 그대로: `Priority()`를 사용하려면 `PsychLinuxConfiguration` 스크립트를 최소 1회 실행하고 안내를 따라야 합니다. `DownloadPsychtoolbox`나 `UpdatePsychtoolbox`로 설치하면 보통 자동 실행되지만, 배포판 패키지 관리자나 NeuroDebian 저장소에서 설치했다면 수동 실행이 `neccessary`할 수 있습니다.
- **[역주]** 원문에 `"neccessary"`(`necessary`의 오타)가 있습니다.
- GNU/Linux는 **`0`~`99`** 범위의 우선순위 단계를 지원합니다.
  - `0`: 표준 비실시간 시분할(timesharing) 모드 — 다른 모든 앱과 공정하게 자원 공유.
  - `1` 이상: 실시간 모드 — 숫자가 클수록 우선순위가 높지만 시스템 프로세스를 방해할 위험도 커짐. 다른 실시간 앱과 병행 실행하며 상대 우선순위를 높여야 하는 경우가 아니라면 **보통 `1`이면 충분**합니다.
- **메모리 잠금(memory locking)**: 실시간 모드에서는 MATLAB/Octave 메모리를 물리 RAM에 고정해 디스크로 페이징되는 것을 막으려 시도합니다. 일부 구형 Linux 환경에서는 잠금 가능 메모리가 설치된 RAM의 **최대 50%**로 제한되어 있어, 그 이상이 필요하면 메모리 잠금만 실패하고 안내 경고를 출력한 뒤 실시간 스케줄링은 그대로 유지됩니다.
- 구형 단일 프로세서 컴퓨터에서는 실시간 모드로 중단 불가능한 무한 루프를 돌리면 시스템이 멈춰 강제 재부팅이 필요할 수 있으므로 주의해야 합니다.

### 외부 장치 연동 및 실기 검증 주의
- **[역주]** 아이트래커(EyeLink 등), EEG/fMRI 트리거 박스, 시리얼(`IOPort`)/USB 장치, 저지연 오디오 드라이버 등 **외부 하드웨어 장치와 함께 사용할 때** `Priority`를 높이면 OS별 스케줄링 정책에 따라 드라이버 스레드나 I/O 응답과 충돌하거나 예상과 다르게 애매하게 동작할 수 있습니다. 본 실험에 적용하기 전에는 반드시 실제 실험실 장비·OS 조합에서 `Priority` 적용 유무별 타이밍 지터와 외부 장치 통신 안정성을 **실기 검증**해야 하며, 종료 및 `try-catch` 오류 복구 경로에서 `Priority(0)`으로 원복하는 것이 필수입니다.

## 원문 미확인 사항

- OS X에서 `newPriority`의 정확한 최대 허용값(공식에 `priority/10`이 등장하나 유효 상한은 원문 미명시): `미확인`
- `MaxPriority` 함수와의 연동 규칙 및 최신 macOS/Windows 10·11/최신 Linux 커널에서의 동작 변경 여부: `미확인`

## 관련 함수

- OS X / Windows: `Rush`
- OS 9: `Rush`, `ScreenTest`, `RushTest`, `LoopTest`
