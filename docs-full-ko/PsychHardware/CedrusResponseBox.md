# CedrusResponseBox — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CedrusResponseBox
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CedrusResponseBox — Cedrus XID 반응 버튼 박스 드라이버](../../docs/PsychHardware/CedrusResponseBox.md)

---

##### > Psychtoolbox > PsychHardware

`CedrusResponseBox` — Cedrus 반응 박스(Response Boxes) 인터페이스입니다.

이 함수는 Cedrus사의 반응 버튼 박스, 구체적으로 RB 530, ..., 830 모델 및 XID 프로토콜을 지원하는 호환 모델에 대한 인터페이스를 제공합니다(https://www.cedrus.com 참고).

이 반응 박스들은 시리얼 회선 링크 인터페이스 또는 시리얼 링크 인터페이스를 에뮬레이션하는 USB 인터페이스로 연결되며, 통신에 XID 프로토콜을 사용합니다. 자세한 내용은 https://www.cedrus.com/xid 를 참고하십시오.

이 함수를 사용하면 박스에 연결을 설정하고, 일부 매개변수를 제어하며, 무엇보다 버튼 상태와 관련된 버튼 누름 타임스탬프를 조회할 수 있습니다.

아래에 나열된 것처럼 서로 다른 인자를 받고 반환하는 여러 하위 명령을 지원합니다.

### 제한 사항 (Limitations)

현재 기능은 주로 버튼 조회(및 RJ-45 커넥터 상태 조회), 타임스탬프 조회, 그리고 박스 내장 타이머 제어로 제한되어 있습니다. TTL 포트의 기본 구성도 지원하지만, 버튼 디바운스 시간(button debounce time) 같은 박스의 모든 설정을 아직 다 지원하지는 않습니다. 이러한 호출을 추가하는 것은 간단하고 직관적입니다.

실제 사용 경험상 Cedrus 박스와의 통신은 상당히 자주 불안정했습니다. 이것이 Cedrus 장치와 펌웨어 또는 프로토콜의 설계 결함 때문인지, 아니면 프로그래밍 문서가 불완전해 드라이버 구현에 문제가 있는 것인지는 아직 단정하기 어렵습니다. 그러나 서로 다른 운영체제, 시리얼 포트 드라이버, 서로 다른 사람들이 작성한 툴박스 구현체에서도 동일한 문제가 재현되었으므로 단일 구현의 단순한 오류는 아닌 것으로 보입니다. 전반적으로 박스가 동작하기는 하지만, 통신이 성립할 때까지 스크립트를 여러 번 재시작해야 하거나 TTL RJ-45 커넥터 구성 같은 고급 기능이 뚜렷한 이유 없이 불안정하게 동작하더라도 놀라지 마십시오. Cedrus 측에 문의했으나 현재까지 해결책이나 회신은 없습니다.

요약하자면, 골칫거리 없이 안정적으로 쓸 수 있는 반응 박스를 찾고 있다면 Cedrus 장치는 구입하지 마십시오!

### 하위 함수와 그 의미 (Subfunctions and their meaning)

장치 초기화 및 종료 함수: 스크립트의 시작과 끝에서 한 번씩만 호출하십시오. 이 함수들은 느립니다!

```matlab
handle = CedrusResponseBox('Open', port [, lowbaudrate]);
```

- 지정된 시리얼 `'port'`에 연결된 호환 반응 박스를 엽니다. `'port'` 이름은 운영체제마다 다릅니다. Windows의 전형적인 포트 이름은 `'COM2'`인 반면, OS X이나 Linux의 전형적인 포트 이름은 시리얼 포트 장치 파일 이름입니다(예: OS X에서는 `'/dev/cu.usbserial-FTDI125ZX9'`, Linux에서는 `'/dev/ttyS0'`).
- OS X의 모든 이름은 `'/dev/cu.XXXXX'` 형태이며, 여기서 `XXXXX` 부분은 시리얼 포트 장치에 따라 달라집니다(일반적으로 제품명이 `XXXXX`인 Serial-over-USB 장치의 경우 `'/dev/cu.usbserial-XXXXX'`).
- Linux의 모든 이름은 표준 시리얼 포트의 경우 `'/dev/ttySxx'` 패턴(예: 시스템의 첫 번째 시리얼 포트는 `'/dev/ttyS0'`), USB 프로토콜 위에서 에뮬레이션된 시리얼 회선인 Serial-over-USB 장치의 경우 `'/dev/ttyUSBxx'` 형태(예: 첫 번째 장치는 `'/dev/ttyUSB0'`)입니다.
- 연결이 성립되고 몇 가지 테스트와 초기화가 완료되면, 다른 모든 하위 함수에서 사용할 고유 식별자인 장치 `'handle'`을 반환합니다.
- 기본값으로 통신 링크는 115200 Baud 전송 속도로 열립니다(박스의 모든 DIP 스위치가 `'down'` 위치에 있어야 합니다!). 높은 전송 속도에서 시스템이 불안정하게 동작하는 경우 선택적 플래그 `'lowbaudrate'`를 `1`로 지정하면 장치를 열 때 속도를 56 kBaud로 낮춥니다.
- 기본값으로 이 스크립트는 통신에 Psychtoolbox 자체 시리얼 링크 드라이버인 `IOPort()`를 사용합니다(`ptb_cedrus_drivertype = 2`). 테스트를 위해 다른 드라이버를 사용하고 싶다면 코드 내부의 `'ptb_cedrus_drivertype'` 매개변수를 지원하는 드라이버 ID(MATLAB `serial()`)로 변경하십시오. 이 옵션은 향후 제거될 수 있으며 디버깅 전용입니다!

```matlab
CedrusResponseBox('Close', handle);
```

- 반응 박스와의 연결을 닫습니다. 이 명령 이후 `'handle'`은 무효가 됩니다.

```matlab
CedrusResponseBox('CloseAll');
```

- 모든 반응 박스와의 모든 연결을 닫습니다. 빠른 종료를 위한 편의 함수입니다.

```matlab
dev = CedrusResponseBox('GetDeviceInfo', handle);
```

- 장치에 대해 조회한 정보를 구조체 `'dev'`로 반환합니다. `'dev'`에는 다음 필드가 포함됩니다(일부 발췌):

일반 정보:
- `dev.Name`: 장치 이름 문자열.
- `dev.VersionMajor` 및 `dev.VersionMinor`: 주(Major) 및 부(Minor) 펌웨어 리비전 번호.
- `dev.productId`: 장치 종류(예: `'Lumina'`, `'VoiceKey'` 또는 `'RB response pad'`).
- `dev.modelId`: 장치가 RB response pad인 경우 하위 모델명(예: `'RB-530'`, `'RB-730'`, `'RB-830'` 또는 `'RB-834'`).
- `dev.port`: 열기 함수에 전달된 시리얼 포트 이름.

타이밍 진단 정보(값이 `-1` 또는 `0`이면 보통 "정보 없음"을 의미):
- `dev.roundtriptime`: 박스와의 통신에서 추정된 왕복 지연 시간(roundtrip latency)의 중앙값(초 단위).
- `dev.roundtripstddev`: 왕복 지연 시간 측정치의 평균 대비 표준편차(초 단위). 값이 크면 운영체제의 스케줄링 상태가 나쁘며 보고되는 이벤트 타임스탬프가 그만큼 불확실할 수 있음을 의미합니다.
- `dev.rttresetdelay`: 반응 시간 타이머 리셋 시퀀스의 소요 시간(초 단위). 3 ms를 초과하는 값은 박스 자체나 통신 링크에 문제가 있음을 나타내며, 측정된 이벤트 시각이나 반응 시간을 신뢰할 수 없을 수 있습니다!

### 스크립트 실행 중 사용하는 함수 (가능한 한 빠르게 동작하도록 설계됨)

```matlab
CedrusResponseBox('ClearQueues', handle);
```

- 모든 큐를 비우고 대기 중인 모든 데이터를 버립니다.

```matlab
[status = ] CedrusResponseBox('FlushEvents', handle);
```

- 대기 중인 이벤트 큐를 비웁니다(flush). 시행(trial)에서 응답 수집을 시작하기 전에 남아 있는 이전 버튼 누름 또는 뗌 이벤트를 제거하는 데 사용합니다. 예를 들어 피험자의 키 누름을 기다렸다가 `'GetButtons'` 또는 `'WaitButtons'`로 키 누름을 받아 응답 수집과 시행을 마쳤더라도, 피험자가 버튼에서 손을 떼면 뗌 이벤트(release event)가 추가로 발생합니다. 또한 피험자가 실수로 버튼을 건드릴 수도 있으므로, 새 시행 전에 큐를 비워 두는 것이 좋습니다.
- 이 함수에는 두 번째 용도도 있습니다. 선택적 출력 인자 `'status'`를 받으면 모든 버튼의 현재 상태(즉, 현재 눌려 있는지 여부)를 반환합니다.
- `status`는 3행 8열 행렬입니다. 1행은 박스의 최대 8개 푸시버튼 상태, 2행은 RJ-45 액세서리 커넥터의 TTL 라인 상태, 3행은 `VoiceKey`(있는 경우)의 상태를 나타냅니다. 각 행의 1~8열은 버튼 1~8, TTL 라인 1~8 또는 `VoiceKey` 입력 1~8에 해당합니다.

CB-530의 `status` 1행(`status(1,:)`) 매핑은 다음과 같습니다:
`[top ??? left middle right bottom]` — 두 번째 항목은 연결된 버튼이 없지만 스캐너 트리거 입력일 수 있습니다. 다른 박스에서는 매핑이 다를 수 있습니다.

타이밍에 크게 구애받지 않고 다음 단계로 넘어가기 전에 피험자가 현재 어떤 버튼을 누르고 있는지만 확인하고 싶을 때 유용합니다. 예를 들어 현재 눌려 있을 수 있는 모든 버튼을 피험자가 뗄 때까지 기다리기 위해 다음과 같이 자주 작성합니다:

```matlab
buttons = 1;
while any(buttons(1,:))
  buttons = CedrusResponseBox('FlushEvents', mybox);
end
```

```matlab
evt = CedrusResponseBox('GetButtons', handle);
```

- 박스에서 큐에 쌓인 다음 버튼 누름 또는 버튼 뗌 이벤트를 반환합니다. 박스의 버튼이 눌리거나 떼어질 때마다, 그리고 액세서리 커넥터의 상태가 바뀔 때마다 박스에서 컴퓨터로 `"event"` 데이터 패킷이 전송됩니다. 이 패킷에는 박스의 반응 시간 타이머로 측정한 트리거 이벤트 시각이 타임스탬프로 기록됩니다.
- 이 함수는 그러한 이벤트가 있는지 확인해, 있으면 그 설명을 `'evt'` 구조체로 반환합니다. 대기 중인 이벤트가 없으면 빈 `'evt'`(즉 `isempty(evt)`가 참)를 반환합니다.

실제로 가져온 이벤트에 대한 `'evt'` 구조체 필드:
- `evt.raw`: 이벤트를 기술하는 원시("raw") 바이트. 디버깅 전용입니다.
- `evt.port`: 이벤트가 발생한 장치 포트 번호. 푸시버튼과 스캐너 트리거는 포트 `0`, RJ-45 TTL 커넥터는 포트 `1`, 보이스키(있는 경우)는 포트 `2`입니다.
- `evt.action`: 이벤트를 유발한 동작:
  - 푸시버튼: `1` = 버튼 누름, `0` = 버튼 뗌.
  - RJ-45 I/O 라인: `1` = TTL 라인 high, `0` = TTL 라인 low.
  - VoiceKey: `1` = 음성 시작(onset), `0` = 음성 종료/무음(offset/silence).
- `evt.button`: 눌리거나 떼어진 버튼 번호(`1`~`8`) 또는 high/low로 전환된 TTL 라인 번호. 번호는 반응 박스 모델마다 다릅니다.
- `evt.buttonID`: 눌린 버튼의 설명적 이름 문자열(예: `'top'`, `'left'`). 이 매핑은 RB-530 반응 박스에서만 의미가 있다는 점에 유의하십시오.
- `evt.rawtime`: 반응 시간 타이머가 마지막으로 리셋된 이후 이벤트 발생 시각(초 단위, 밀리초 해상도). 이 값은 항상 유효하지만 Psychtoolbox 내부의 다른 타임스탬프나 시간 측정치와 직접 비교할 수는 없습니다.

```matlab
evt = CedrusResponseBox('WaitButtons', handle);
```

- `'GetButtons'`와 동일한 정보를 조회하고 반환하지만, 이벤트가 들어올 때까지 기다립니다. 사용 가능한 이벤트가 없으면 하나가 들어올 때까지 대기합니다.

```matlab
evt = CedrusResponseBox('WaitButtonPress', handle);
```

- `WaitButtons`와 유사하지만 피험자가 키를 *누를* 때까지 기다립니다. 키가 떼어졌다는 신호는 받아들이지 않으며 버튼 뗌 이벤트는 그대로 폐기됩니다.

```matlab
evt = CedrusResponseBox('GetBaseTimer', handle [, nSamples=1]);
```

- 박스의 기준 타이머(base timer) 현재 시각을 조회합니다. 반환 값은 초 단위이며 해상도는 밀리초입니다. `evt.basetimer`는 시리얼 링크 수신 지연이 보정되었을 수 있는 타이머 시각이고, `evt.ptbreceivetime`은 데이터 수신 시점에 PTB의 `GetSecs()`로 측정한 타임스탬프입니다. `evt.ptbtime`은 매핑이 가능한 경우 기준 타이머 시각을 PTB `GetSecs` 시간계로 매핑한 값이며, 불가능하면 이 필드는 존재하지 않습니다.
- 모든 것이 정상이면 `evt.ptbreceivetime`과 `evt.ptbtime` 사이에 큰 차이가 없어야 합니다. 큰 차이가 난다면 박스 연결의 타이밍 문제, 컴퓨터 타이머나 박스 하드웨어 타이머의 문제, 또는 컴퓨터 타이머와 박스 타이머 간의 상당한 클록 드리프트(clock-drift)를 의미합니다. 어느 경우든 반응 시간 측정 등에 문제가 발생합니다.
- 이 함수는 타이머 조회를 수행하기 전에 큐에 대기 중인 모든 이벤트를 자동으로 폐기한다는 점에 유의하십시오!
- 선택적 인자 `'nSamples'`를 사용하면 PTB 타이머 대 반응 박스 타이머 비교 샘플을 여러 번 측정할지 지정할 수 있습니다. `'nSamples'`를 1보다 큰 값으로 설정하면 각 측정치에 대응하는 `nSamples`개 원소의 셀 배열(cell array)이 반환됩니다. 이를 통해 예를 들어 PTB 타이머와 박스 타이머가 서로 드리프트하는지 확인할 수 있습니다.

```matlab
resetTime = CedrusResponseBox('ResetRTTimer', handle);
```

- 박스의 반응 시간 타이머를 0으로 리셋합니다. 시간 측정이나 반응 시간 측정에 `evt.ptbtime` 타임스탬프를 사용한다면 이 호출은 필요하지 않습니다. 그러나 비보정 모드를 사용해 `evt.rawtime` 값을 직접 사용하는 경우, 반응 시간 측정의 영점 기준선(zero baseline)을 설정하는 데 유용할 수 있습니다. 다만 리셋 명령 전송에 따른 통신 지연을 안정적으로 측정할 수 없으므로, 이처럼 소프트웨어 트리거 방식으로 타이머를 리셋하는 것은 가장 신뢰할 수 있는 방법은 아닐 수 있습니다. 이 함수는 리셋이 수행된 시점에 대한 PTB의 최선 추정치인 `'resetTime'`(실질적으로 리셋 명령을 전송한 시점의 `GetSecs()` 타임스탬프)을 반환합니다.
- 이 함수는 조회를 수행하기 전에 큐에 대기 중인 모든 이벤트를 자동으로 폐기한다는 점에 유의하십시오!

```matlab
slope = CedrusResponseBox('GetBoxTimerSlope', handle);
```

- 컴퓨터 클록과 장치 클록 간의 기울기(드리프트)를 계산합니다. `'slope'`는 박스 시간으로 1초가 "경과"할 때 컴퓨터의 `GetSecs` 시간으로는 몇 초가 "경과"하는지를 알려 줍니다. 장치를 열 때 드라이버가 장치 기준 타이머의 타임스탬프를 기록해 두며, 이 함수도 타임스탬프를 새로 측정한 뒤 두 차이의 비율을 계산합니다. `CedrusResponseBox('Open')` 이후 이 함수를 호출할 때까지 오래 기다릴수록 클록 드리프트 추정치가 더 정확해집니다.

```matlab
roundtrip = CedrusResponseBox('RoundTripTest', handle);
```

- 박스에 대해 왕복 테스트(roundtrip test)를 100회 실행합니다. PTB와 박스 사이에서 데이터를 100번 왕복 에코(echo)하며 지연 시간을 측정합니다(초 단위, 밀리초 해상도). 평가와 디버깅을 위해 모든 샘플의 벡터가 `'roundtrip'`으로 반환됩니다. 측정된 지연 시간은 `'GetBaseTimer'` 하위 함수의 지연 보정에도 사용됩니다. 다만 반응 박스 연결을 열 때 왕복 테스트가 자동으로 수행되므로 직접 호출할 일은 드뭅니다.
- 이 함수는 조회를 수행하기 전에 큐에 대기 중인 모든 이벤트를 자동으로 폐기한다는 점에 유의하십시오!

```matlab
[currentMode] = CedrusResponseBox('SetConnectorMode', handle [, mode]);
```

- 외부 액세서리 커넥터의 동작 모드를 설정하거나 조회합니다. `'mode'`는 다음 텍스트 문자열 중 하나입니다:
  - `'GeneralPurpose'`: 핀의 입출력 할당을 아래 `'DefineInputLinesAndLevels'` 하위 명령으로 자유롭게 프로그래밍할 수 있으며, 출력 라인은 아래 `'SetOutputLineLevels'` 명령을 사용할 때만 변경됩니다. 커넥터가 스스로 상태를 바꾸지 않습니다.
  - `'ReflectiveContinuous'`: 라인 레벨이 버튼 상태를 그대로 반영합니다. 버튼이 눌려 있으면 라인이 활성 상태가 되고, 버튼을 다시 떼면 비활성 상태가 됩니다.
  - `'ReflectiveSinglePulse'`: 박스의 버튼이 눌릴 때 출력 라인으로 단일 펄스를 보냅니다. 버튼을 뗄 때는 아무것도 보내지 않습니다.
  - `'ReflectiveDoublePulse'`: 박스의 버튼이 눌릴 때 출력 라인으로 펄스를 하나 보내고, 버튼을 뗄 때 또 하나의 펄스를 보냅니다.
- `'mode'`를 생략하면 현재 모드를 조회하여 반환 인자 `'currentMode'`로 돌려줍니다. `mode`를 지정하면 아무것도 반환하지 않습니다.

```matlab
CedrusResponseBox('SetOutputLineLevels', handle, outlevels);
```

- 액세서리 커넥터의 출력 라인을 `'outlevels'`에 지정된 상태로 설정합니다. `outlevels`는 0과 1로 이루어진 8요소 벡터입니다. 각 원소는 하나의 출력 핀에 대응하며 그 값이 해당 핀의 출력 레벨을 설정합니다. 예: `outlevel = [1,1,1,1,0,0,0,0]`은 번호가 가장 낮은 4개 라인(라인 0, 1, 2, 3)을 `'1'`(활성)로, 번호가 가장 높은 4개 라인(라인 4, 5, 6, 7)을 `'0'`(비활성)으로 설정합니다.
- 이 명령은 XID 명령 `'ah'`에 해당하며, 커넥터가 `'GeneralPurpose'`로 설정되어 있을 때만 유효합니다.

```matlab
CedrusResponseBox('DefineInputLinesAndLevels', handle, inputlines, logiclevel, debouncetime);
```

- 커넥터에서 어떤 라인을 입력으로 쓸지 정의합니다. `'inputlines'`는 입력 라인의 번호들을 담은 벡터이며, 나머지 모든 라인은 출력 라인으로 지정됩니다. 예를 들어 `inputlines = [0, 2, 4]`는 라인 0, 2, 4를 입력으로, 나머지 라인 1, 3, 5, 6, 7을 출력으로 설정합니다. `'logiclevel'`은 입력 라인의 기본 TTL 레벨이 low(`logiclevel=1`)인지 high(`logiclevel=0`)인지를 지정합니다. 예: `logiclevel = 1`이면 라인이 기본적으로 low로 풀다운되어 있으므로, 레벨이 TTL high 상태로 올라갈 때 active high 상태를 감지합니다. 인자 `'debouncetime'`은 입력 라인의 디바운스 시간(밀리초 단위)이어야 합니다. 입력 라인에 이벤트가 발생한 뒤 박스는 `'debouncetime'`밀리초 동안 해당 입력 라인의 추가 이벤트를 모두 무시합니다.
- 이 명령은 XID 명령 `'a4'`, `'a50'`, `'a51'` 및 `'a6'`에 해당하며, 커넥터가 `'GeneralPurpose'`로 설정되어 있을 때만 유효합니다.

```matlab
inputLines = CedrusResponseBox('ReadInputLines', handle);
```

- 커넥터 입력 라인의 현재 상태를 읽습니다. 각 원소가 하나의 입력 라인에 대응하며 `1`은 활성, `0`은 비활성을 나타내는 8요소 벡터를 반환합니다. 이 명령은 XID 명령 `'ar'`에 해당합니다.
- 이 함수는 조회를 수행하기 전에 큐에 대기 중인 모든 이벤트를 자동으로 폐기한다는 점에 유의하십시오!
- 커넥터가 `'GeneralPurpose'`로 설정되어 있을 때만 유효합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/CedrusResponseBox.m`
