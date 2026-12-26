# KbQueueCreate

- **원문 URL**: https://psychtoolbox.org/docs/KbQueueCreate
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `KbQueueCreate` 문서 전체 요약·재구성 (호출 문법, `KbCheck`/`KbWait` 대비 장단점, HID 장치 지원 및 호출 순서 규칙, 6개 선택 인자, 동일 페이지 내 포함된 `KbQueueStart`/`KbQueueStop`/`KbQueueCheck`/`KbQueueWait`/`KbQueueFlush`/`KbQueueRelease` 요약, 명령 입력 기록 주의사항, 관련 함수). 단, OS별 `flags` 상세 목록, Windows·Linux 및 최신 macOS에서의 내부 큐 용량·권한 요구사항, `keyList` 형식 오류 시 동작 및 `numSlots` 상한은 원문 미기재(`미확인`).

## 개요

`KbQueueCreate`는 지정한 HID 입력 장치(또는 기본 장치)에서 발생하는 키·버튼 이벤트를 백그라운드 큐로 수집하기 위한 키보드 큐를 생성하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/KbQueueCreate.m`)

`KbQueueCreate`, `KbQueueStart`, `KbQueueStop`, `KbQueueCheck`, `KbQueueWait`, `KbQueueFlush`, `KbQueueRelease` 함수군은 `KbCheck`와 `KbWait`의 대체 수단으로 제공됩니다.

```matlab
KbQueueCreate([deviceNumber][, keyList][, numValuators=0][, numSlots=10000][, flags=0][, windowHandle=0])
```

## `KbCheck`·`KbWait` 대비 장점과 한계

### 장점

1. `KbCheck`나 `KbWait`가 놓칠 수 있는 짧은 키 입력을 신뢰성 있게 감지합니다.
2. 키가 눌린 시각을 더 정확하게 기록합니다.
3. 키에서 손을 뗀(release) 시각도 함께 기록합니다.

### 한계

1. `KbQueueCheck`를 호출하기 전에 같은 키를 여러 번 누르면, 해당 키에 대해서는 **첫 번째**와 **마지막** 누름·뗌 시각만 복원할 수 있습니다(다른 키의 기록에는 영향을 주지 않습니다).
2. OS X에서 매우 빠르게 여러 키를 연달아 누르면, 이론적으로는 큐가 비워지는 속도보다 더 빨리 채워져 큐가 가득 찬 동안 일시적으로 키 이벤트가 유실될 수 있습니다. 다만 이 큐는 최대 **30개** 이벤트를 담을 수 있고 이벤트가 지속적으로 제거·처리되므로, 실제 사용에서는 문제가 될 가능성이 낮다고 안내합니다.
- **[역주]** 원문은 구 macOS 명칭인 `OSX` 기준으로 최대 30개 이벤트 큐 용량을 설명합니다. 최신 macOS나 Windows·Linux의 내부 큐 용량 및 백엔드 처리 방식은 이 페이지에 별도로 적혀 있지 않습니다(`미확인`).

## 입력 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `deviceNumber` | 선택 | 첫 번째 장치 (`KbCheck`와 동일) | HID 입력 장치 번호. 음수(`< 0`)를 지정하거나 생략하면 기본 장치를 사용합니다. 키보드, 키패드, 마우스, 조이스틱, 게임패드, 터치패드 등 버튼이나 키가 있는 "키보드 유사(keyboard like)" HID 장치를 지정할 수 있어, 마우스 움직임은 무시하고 마우스·조이스틱 버튼만 반응 장치로 쓸 수 있습니다. |
| `keyList` | 선택 | 미지정(전체 키 허용) | 길이 **256**의 `double` 벡터(`logical`이 아님). 각 원소는 특정 키에 대응하며(`KbName`으로 키와 위치 매핑), 값이 `0`인 키의 이벤트는 큐에 추가되지 않고 보고되지도 않습니다. |
| `numValuators` | 선택 | `0` | 추가로 기록·보고할 값의 최대 개수. `0`보다 큰 값을 지정하면 선택한 장치와 운영체제가 지원하는 경우 추가 정보가 기록됩니다(예: 마우스 등 포인팅 장치의 위치, 조이스틱 각 축 상태 등). 포인팅 장치·조이스틱 위치 보고에는 최소 `2` 이상이 필요합니다. 터치 장치에서는 `2`를 주면 마우스처럼, `4` 이상(`>= 4`)을 주면 터치스크린처럼 취급하지만, 터치 장치는 `TouchQueueCreate`·`TouchEventGet` 등 전용 함수를 쓰는 편이 편리합니다. 추가 기록 정보 조회는 `help KbEventGet`을 참고합니다. |
| `numSlots` | 선택 | `10000` | 이벤트 버퍼가 저장할 수 있는 최대 이벤트 개수. 스크립트가 `KbEventGet()`이나 `KbEventFlush()`로 주기적으로 이벤트를 제거하지 않으면 버퍼가 가득 차며, `numSlots`개에 도달하면 새 이벤트 기록을 멈춥니다. `numValuators > 0`으로 마우스 이동이나 터치스크린 입력처럼 초당 수백 건 이상 발생하는 동적(움직임) 데이터를 저장할 때는 기본값 `10000`이 부족할 수 있습니다. |
| `flags` | 선택 | `0` | 큐의 특수 동작 모드를 지정하는 OS별 플래그. 최신 지원 목록은 `PsychHID KbQueueCreate?`로 확인하며, 일반적으로는 지정할 필요가 없습니다. |
| `windowHandle` | 선택 | `0` | 연결할 온스크린 창의 핸들(선택 사항). 기본값에서는 모든 창과 화면의 입력을 받습니다. 원문 시점 기준으로 Linux/X11 이외의 시스템에서는 조용히 무시됩니다. |

- **[역주]** 원문 본문에 `(like KbCheck))`처럼 닫는 괄호가 하나 더 들어간 오타가 있습니다.

## 호출 순서 및 수명 주기 규칙

- `KbQueueCreate`를 먼저 호출하지 않고 다른 `KbQueue*` 함수를 호출하면 오류가 발생합니다.
- `KbQueueCreate`보다 나중에 `KbQueueRelease`를 호출한 상태에서 다른 `KbQueue*` 함수를 호출해도 오류가 발생합니다.
- `KbQueueCreate`는 `KbQueueRelease`를 먼저 호출하지 않고도 언제든 다시 호출할 수 있습니다(예: 다른 장치로 전환하거나 큐 대상 키 목록 변경).
- `KbQueueCreate`만 호출해서는 이벤트가 큐로 전달되지 않으며, `KbQueueStart` 또는 `KbQueueWait`를 호출해야 전달이 시작됩니다.

## 원문에 함께 요약된 `KbQueue` 계열 함수

공식 `KbQueueCreate` 문서에는 같은 계열 함수들의 기본 사용법도 함께 정리되어 있습니다.

- `KbQueueStart([deviceNumber])`: 지정한 장치의 키보드 이벤트를 큐로 전달하기 시작합니다.
- `KbQueueStop([deviceNumber])`: 새 이벤트의 큐 전달을 중단합니다. 이미 큐에 들어온 이벤트 데이터는 지워지지 않으며 `KbQueueCheck`로 읽을 수 있습니다.
- `[pressed, firstPress, firstRelease, lastPress, lastRelease] = KbQueueCheck([deviceNumber])`: 직전 `KbQueueCheck`, `KbQueueStart`, `KbQueueWait` 호출 이후의 키 입력 데이터를 반환합니다. 채점(scored)된 이벤트는 지우지만, 아직 처리 중인 미채점(unscored) 이벤트는 큐에 남아 있을 수 있습니다. 각 시간 배열에서 값이 `0`이면 해당 키 이벤트가 감지되지 않았음을 뜻하며, `KbName(firstPress)` 등으로 해당 키를 식별할 수 있습니다. `KbCheck` 호환을 위해 `ptb_kbcheck_disabledKeys`(`help DisableKeysForKbCheck` 참고)에 등록된 키는 `pressed`를 참으로 만들지 않고 반환 배열에서 `0`으로 처리되지만, `KbQueueCreate`에 `keyList`를 전달하는 방법이 더 권장됩니다.
- `secs = KbQueueWait([deviceNumber])`: 아무 키나 눌릴 때까지 대기하고 눌린 시각을 반환합니다. 큐를 방금 생성·시작한 직후가 아니라면 이전 이벤트를 비우기 위해 호출 직전에 `KbQueueFlush`를 실행해야 합니다. `keyList`로 비활성화한 키와 전역 변수 `ptb_kbcheck_disabledKeys`에 등록된 키에는 반응하지 않습니다(`KbQueueCheck`를 반복 호출하는 방식으로 구현됨).
- `KbQueueFlush([deviceNumber])`: 큐의 미처리 이벤트를 모두 제거하고, 이미 채점된 이벤트도 `0`으로 초기화합니다.
- `KbQueueRelease([deviceNumber])`: 큐 관련 자원을 해제합니다. 호출 후 다른 `KbQueue*` 함수를 쓰려면 `KbQueueCreate`를 다시 호출해야 합니다. 정리 시점(예: `'clear mex'` 호출 시)에 자동으로 호출되므로 생략할 수도 있지만, 생략하면 메모리가 계속 할당된 채 추가 스레드가 불필요하게 실행되는 비용이 따릅니다.
- **[역주]** `KbQueueRelease` 설명 원문에는 `(e.g., when 'clear mex' is invoked and can be omitted expense of ...`처럼 닫는 괄호 `)`와 `at the`가 빠진 오타가 있습니다. 또한 이 페이지에서는 계열 함수들의 인자를 모두 `deviceNumber`로 표기하지만, 개별 문서(`KbQueueStart`, `KbQueueCheck` 등)에서는 `deviceIndex`로 표기합니다.

## 주의사항

- `KbQueue` 명령을 실행하기 위해 키보드로 입력한 키 동작도 모두 기록됩니다. 예를 들어 `KbQueueStart`를 실행할 때 누른 엔터(carriage return)의 뗌(release) 이벤트나, `KbQueueCheck`를 호출하기 위해 누르고 뗀 키들도 큐에 기록될 수 있습니다.

## 원문 미확인 사항

- `flags` 인자의 OS별 구체적 비트 플래그 값 및 동작(`PsychHID KbQueueCreate?` 참조 안내만 기재): `미확인`
- Windows·Linux·최신 macOS(Apple Silicon 등)에서의 내부 큐 용량, 접근 권한 요구사항 및 Linux Wayland 환경에서의 `windowHandle` 지원 여부: `미확인`
- `keyList` 길이가 256이 아니거나 `logical` 배열을 전달했을 때의 구체적 오류·처리 동작 및 `numSlots` 최대 허용값: `미확인`

## 관련 함수

- `KbQueueCreate`, `KbQueueStart`, `KbQueueStop`, `KbQueueCheck`, `KbQueueWait`, `KbQueueFlush`, `KbQueueRelease`
