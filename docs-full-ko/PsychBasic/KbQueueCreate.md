# KbQueueCreate — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbQueueCreate
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbQueueCreate — 백그라운드 키보드 이벤트 큐 생성](../../docs/PsychBasic/KbQueueCreate.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
KbQueueCreate([deviceNumber][, keyList][, numValuators=0][, numSlots=10000][, flags=0][, windowHandle=0])
```

`KbQueueCreate`, `KbQueueStart`, `KbQueueStop`, `KbQueueCheck`, `KbQueueWait`, `KbQueueFlush`, `KbQueueRelease` 루틴들은 `KbCheck`와 `KbWait`의 대안을 제공하며 다음과 같은 장점이 있습니다.

1. `KbCheck`나 `KbWait`가 놓칠 수 있는 짧은 키 눌림을 안정적으로 감지합니다.
2. 키 눌림 시각을 더 정확하게 기록합니다.
3. 키 뗌(key release) 시각도 함께 기록합니다.

### 제한 사항 (Limitations)

1. `KbQueueCheck`를 호출하기 전에 같은 키를 여러 번 누르면, 해당 키의 첫 번째 및 마지막 누름·뗌 시각만 복원할 수 있습니다(다른 키에는 영향을 주지 않습니다).
2. OSX에서 많은 키를 매우 빠르게 연속으로 누르면, 적어도 이론적으로는 큐가 비워지는 속도보다 더 빠르게 채워져 가득 찬 동안 일시적으로 키 이벤트가 유실될 수 있습니다. 큐는 최대 30개의 이벤트를 보관하며 이벤트가 지속적으로 제거되고 처리되므로 실제 사용에서 문제가 될 가능성은 낮습니다.

HID 입력 장치의 장치 번호를 `'deviceNumber'`로 지정할 수 있습니다. 허용되는 장치는 키보드, 키패드, 마우스, 조이스틱, 게임패드, 터치패드 등 누를 수 있는 버튼이나 키가 있는 "키보드 유사(keyboard like)" 장치입니다. 이 방식으로 마우스 이동 등은 무시하고 마우스나 조이스틱의 버튼을 응답 장치로 사용할 수 있습니다. `deviceNumber`를 지정하지 않으면(`KbCheck`와 마찬가지로) 첫 번째 장치가 기본값이 됩니다. `KbQueueCreate`를 먼저 호출하지 않으면 다른 루틴들이 오류 메시지를 발생시킵니다. 마찬가지로 `KbQueueCreate`보다 `KbQueueRelease`가 더 최근에 호출된 경우에도 다른 루틴들이 오류 메시지를 발생시킵니다.

`KbQueueRelease`를 호출하지 않고도 언제든지 `KbQueueCreate`를 다시 호출할 수 있습니다(예: 새 장치로 전환하거나 큐에 기록할 키 목록을 변경할 때).

#### `KbQueueCreate([deviceNumber][, keyList][, numValuators=0][, numSlots=10000][, flags=0][, windowHandle=0])`

지정한(또는 기본) 장치 번호에 대한 큐를 생성합니다. 장치 번호가 `0`보다 작으면 기본 장치가 사용됩니다.

- `'keyList'`는 각 요소가 특정 키에 대응하는 선택적 길이 256의 `double` 벡터입니다(`logical`이 아님; 키와 위치 간 매핑에는 `KbName`을 사용합니다). 특정 키에 해당하는 `double` 값이 `0`이면 해당 키의 이벤트는 큐에 추가되지 않으며 보고되지도 않습니다.
- `'numValuators'`는 추가로 보고할 값의 선택적 최대 개수입니다. 기본값은 `0`입니다. `0`보다 큰 값을 지정하면, 선택한 입력 장치 종류와 운영체제가 이를 지원하는 경우 추가 정보가 기록됩니다. 마우스 같은 포인팅 장치에서는 마우스 위치가 보고될 수 있고, 조이스틱에서는 여러 축의 상태 등이 보고될 수 있습니다. 마우스/조이스틱/포인팅 장치의 위치 보고를 위해서는 `numValuators`가 최소 `2` 이상이어야 합니다. 터치 장치에서는 값이 `2`이면 마우스처럼 취급하고, `4` 이상이면 터치스크린으로 취급합니다. 다만 터치 장치의 경우 편리한 처리를 위해 `TouchQueueCreate`, `TouchEventGet` 등 별도의 함수가 제공됩니다. 추가로 기록된 정보를 가져오는 방법은 `"help KbEventGet"`을 참고합니다.
- `'numSlots'`는 이벤트 버퍼가 저장할 수 있는 이벤트 개수를 정의합니다. 스크립트가 `KbEventGet()`이나 `KbEventFlush()`로 이벤트를 주기적으로 제거하지 않으면 버퍼가 가득 차게 되며, `'numSlots'`개의 요소가 저장되면 새 이벤트 기록이 중단됩니다. 기본 용량은 `10000`개이며, 초당 수백 건의 이벤트가 발생할 수 있는 마우스 움직임이나 터치스크린 입력 같은 동적(모션) 데이터를 저장하기 위해 `'numValuators' > 0`을 사용하는 경우에는 이 용량이 너무 작을 수 있습니다.
- `'flags'`는 큐의 특수 동작 모드를 정의합니다. 이 값들은 OS별 고유 설정이며, 지원되는 플래그의 최신 목록은 `"PsychHID KbQueueCreate?"`를 참고합니다. 일반적으로는 이 인자가 필요하지 않습니다.
- `'windowHandle'`은 연결할 온스크린 창의 선택적 창 핸들(window handle)을 정의합니다. 기본적으로는 모든 창과 화면에서 입력을 받습니다. 이 인자는 현재 Linux/X11 외의 시스템에서는 조용히 무시됩니다.

`KbQueueStart` 또는 `KbQueueWait`가 호출되기 전에는 어떠한 이벤트도 큐로 전달되지 않습니다. `KbQueueCreate`는 언제든지 다시 호출할 수 있습니다. 또한 이 함수는 버튼이나 키가 있는 다른 HID 장치도 마치 키보드처럼 다룰 수 있습니다(예: 마우스, 조이스틱, 게임패드의 버튼 상태도 기록할 수 있습니다).

#### `KbQueueStart([deviceNumber])`

지정한 장치에서 발생하는 키보드 이벤트를 큐로 전달하기 시작합니다.

#### `KbQueueStop([deviceNumber])`

지정한 장치에서 발생하는 새 키보드 이벤트의 큐 전달을 중지합니다. 이미 큐에 들어 있는 이벤트 데이터는 지워지지 않으며 `KbQueueCheck`로 복원할 수 있습니다.

#### `[pressed, firstPress, firstRelease, lastPress, lastRelease] = KbQueueCheck([deviceNumber])`

이 루틴(`KbQueueCheck`), `KbQueueStart`, 또는 `KbQueueWait`의 가장 최근 호출 이후 지정한 장치에서 발생한 키 입력 데이터를 가져옵니다. 이미 채점된 이벤트는 모두 지우지만, 아직 처리 중인 미채점 이벤트는 큐에 남아 있을 수 있습니다.

- `pressed`: 키가 눌렸는지 여부를 나타내는 불리언(boolean) 값입니다.
- `firstPress`: `KbQueueCheck` 또는 `KbQueueStart`의 가장 최근 호출 이후 각 키가 처음 눌린 시각을 나타내는 배열입니다.
- `firstRelease`: `KbQueueCheck` 또는 `KbQueueStart`의 가장 최근 호출 이후 각 키가 처음 떼어진 시각을 나타내는 배열입니다.
- `lastPress`: `KbQueueCheck` 또는 `KbQueueStart`의 가장 최근 호출 이후 각 키가 가장 최근에 눌린 시각을 나타내는 배열입니다.
- `lastRelease`: `KbQueueCheck` 또는 `KbQueueStart`의 가장 최근 호출 이후 각 키가 가장 최근에 떼어진 시각을 나타내는 배열입니다.

`firstPress`, `firstRelease`, `lastPress`, `lastRelease`에서 시각 값이 `0`이면, `KbQueueCheck` 또는 `KbQueueStart`의 가장 최근 호출 이후 해당 키에 대한 이벤트가 감지되지 않았음을 의미합니다.

특정 키를 식별하려면 `KbName`을 사용합니다(예: `KbName(firstPress)`로 이벤트가 발생한 키 목록을 생성합니다).

`KbCheck`와의 호환성을 위해 `ptb_kbcheck_disabledKeys`(`"help DisableKeysForKbCheck"` 참고)에 저장된 키코드는 `pressed`가 참(`true`)을 반환하게 만들지 않으며, 반환되는 배열에서도 모두 `0`으로 처리됩니다. 그러나 더 나은 대안은 `KbQueueCreate`에 `keyList` 인자를 지정하는 것입니다.

#### `secs = KbQueueWait([deviceNumber])`

임의의 키가 눌릴 때까지 기다리고 그 눌림 시각을 반환합니다.

큐를 방금 생성하고 시작한 경우가 아니라면, 이전 이벤트를 비우기 위해 이 함수 바로 직전에 `KbQueueFlush`를 호출해야 합니다.

이 명령은 `KbQueueCreate`의 `keyList` 인자를 통해 비활성화된 키에는 반응하지 않습니다.

`KbQueueWait`는 `KbQueueCheck`를 반복 호출하는 방식으로 구현되어 있으므로, 전역 변수 `ptb_kbcheck_disabledKeys`(`"help DisableKeysForKbCheck"` 참고)에 저장된 키코드에도 반응하지 않습니다.

#### `KbQueueFlush([deviceNumber])`

큐에서 처리되지 않은 모든 이벤트를 제거하고, 이미 채점된 이벤트를 모두 `0`으로 초기화합니다.

#### `KbQueueRelease([deviceNumber])`

큐와 관련된 자원을 해제합니다. 한 번 호출된 후에는 다른 루틴을 사용하기 전에 반드시 `KbQueueCreate`를 다시 호출해야 합니다.

이 루틴은 정리 시점(예: `'clear mex'` 호출 시)에 자동으로 호출되므로 생략할 수도 있지만, 그 대가로 메모리가 계속 할당되어 있고 추가 스레드가 불필요하게 실행된 상태로 남게 됩니다.

`KbQueue` 명령을 실행하기 위해 입력한 키보드 타이핑도 모두 기록된다는 점에 유의합니다. 여기에는 `KbQueueStart`를 실행하기 위해 누른 Enter(carriage return) 키의 뗌 이벤트와 `KbQueueCheck`를 호출하기 위해 누르고 뗀 키들도 포함됩니다.

---

### 관련 항목 (See also)

`KbQueueCreate`, `KbQueueStart`, `KbQueueStop`, `KbQueueCheck`, `KbQueueWait`, `KbQueueFlush`, `KbQueueRelease`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbQueueCreate.m`
