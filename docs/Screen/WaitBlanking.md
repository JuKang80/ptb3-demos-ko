# Screen('WaitBlanking')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-WaitBlanking
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `Screen('WaitBlanking')` 문서 전체 요약·재구성 (모니터 화면 갱신 주기 대기 동작, `windowPtr`·`waitFrames` 인자 및 `framesSinceLastWait` 반환값, 구 OS-9 PTB 코드 호환 전용 안내, `Screen('Flip')` 사용 권장, `EmulateOldPTB` 호환 모드 주의사항). 단, `EmulateOldPTB` 없이 호출했을 때의 오류/동작, `waitFrames <= 0` 또는 비정수 입력 처리, **수직 귀선(vertical retrace)** 대비 정확한 반환 시점과 반환값 자료형은 원문 미기재(`미확인`).

## 개요

`Screen('WaitBlanking')`은 지정한 수의 모니터 화면 갱신 주기(모니터 **주사율(refresh rate)**에 따른 refresh interval)만큼 Psychtoolbox 실행을 멈추고 대기하는 함수입니다.

```matlab
framesSinceLastWait = Screen('WaitBlanking', windowPtr [, waitFrames]);
```

- **구버전 호환 전용**: 이 함수는 오직 구 OS-9 Psychtoolbox 코드를 계속 실행할 수 있게 유지하기 위해서만 제공됩니다.
- **신규 코드에는 반드시 `Screen('Flip')` 사용**: 모든 새 실험 코드에서는 `Screen('WaitBlanking')` 대신 `Screen('Flip')`을 사용해야 합니다. `Flip`은 훨씬 높은 **자극 시작 시점** 타이밍 정확도와 신뢰도를 제공하며, OpenGL 기반 PTB-3의 수많은 신규·유용 기능을 활용할 수 있게 해 줍니다.

## 인자 및 반환값

| 항목 | 구분 / 기본값 | 설명 |
|---|---|---|
| `windowPtr` | 입력 (필수) | 대기할 대상 **온스크린 창** 포인터(핸들) |
| `waitFrames` | 입력 (선택, 기본값 `1`) | 대기할 모니터 화면 갱신 주기 수. 다음 프레임의 시작을 기다리려면 `1`을 지정하거나 생략 |
| `framesSinceLastWait` | 반환값 | 직전에 `Screen('WaitBlanking')` 또는 `Screen('Flip')`이 반환된 시점부터 이번 `WaitBlanking` 호출이 반환될 때까지 경과한 비디오 화면 갱신 주기 수 |

- 원문 그대로 `"windowPtr"`는 대기해야 할 **온스크린 창**을 가리키는 포인터라고 설명합니다(`'"windowPtr" is the pointer to the onscreen window for which we should wait for.'`).
  - **[역주]** 원문에 다음과 같은 문법·표기 오류가 있습니다: (1) `"for which we should wait for"`에 전치사 `for`가 중복 사용되었습니다(`for which we should wait`가 맞습니다). (2) `"windowPtr"`에만 큰따옴표를 쓰고 다른 인자·반환값(`waitFrames`, `framesSinceLastWait`)에는 따옴표를 쓰지 않아 표기가 일관되지 않습니다.

## OS-9 PTB 호환 모드 (`EmulateOldPTB`)

- 구 MacOS-9 또는 구 Windows Psychtoolbox용 레거시 코드를 부득이하게 실행해야 한다면, 스크립트 최상단에 다음 명령을 추가해 호환 모드로 전환할 수 있습니다.

```matlab
Screen('Preference', 'EmulateOldPTB', 1);
```

- **호환 모드의 제약과 경고**:
  - 이 설정은 구 스타일의 오프스크린 창과 `WaitBlanking` 기능을 복원해 주지만, 동시에 OpenGL Psychtoolbox의 신규 기능 대부분을 비활성화합니다.
  - 구 방식으로 새 실험 코드를 작성하지 말아야 합니다.
  - 원문 그대로 에뮬레이션 모드는 비교적 새 기능이어서 중대한 버그가 있을 수 있으므로 각별히 주의해 사용하라고 경고합니다(`"Emulation mode is pretty new and may contain significant bugs, so use with great caution!"`).
  - **[역주]** (1) `"Emulation mode is pretty new"`는 PTB-3 초기 전환기에 작성된 문구로 현재는 오래된 레거시 호환 기능이며, 실무에서는 `Screen('Flip')`으로 마이그레이션하는 것이 권장됩니다. (2) 원문 하단 `"###See also:"`에서 `#` 뒤 공백 누락으로 Markdown 제목이 HTML로 변환되지 않았으며, `See also` 줄에서도 `OpenWindow`만 링크이고 `Flip`과 `Screen('Preference', 'EmulateOldPTB', 1)`는 링크·쉼표 구분 없이 나열되어 있습니다.

## 원문 미확인 사항

- `Screen('Preference', 'EmulateOldPTB', 1)`을 설정하지 않은 일반 PTB-3 상태에서 `Screen('WaitBlanking')` 호출 시 동작(예: 오류 발생 여부): `미확인`
- `waitFrames`에 `0`, 음수 또는 소수를 전달했을 때의 처리 방식: `미확인`
- **수직 귀선(vertical retrace)** 기준 정확한 반환 시점과 `framesSinceLastWait`의 자료형(정수 반올림 여부 등): `미확인`

## 관련 함수

- `OpenWindow`, `Flip`, `Screen('Preference', 'EmulateOldPTB', 1)`
