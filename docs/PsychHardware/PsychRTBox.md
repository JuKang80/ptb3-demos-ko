# PsychRTBox — USTC RTBox 반응 시간 버튼 박스 드라이버

> 📘 원문 번역본: [PsychRTBox — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychRTBox.md)

- 원문: https://psychtoolbox.org/docs/PsychRTBox
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

Xiangrui Li 등이 만든 USTC 반응 시간 버튼 박스(RTBox)용 드라이버예요. 이론상 박스/펌웨어 버전 5까지 지원하지만 Psychtoolbox 개발자가 실측한 건 버전 1.3까지라 이후 버전에서는 버그가 있을 수 있어요. 박스에는 하드웨어 개발팀이 유지하는 대체 드라이버 "RTBox"도 함께 들어 있어요.

RTBox는 USB 장치로 반응 버튼 4개(누름·뗌 보고), 외부 전자 트리거 입력, 시각 자극 시작 시점 보고용 포토다이오드 입력을 제공해요. 내장 고해상도 시계로 모든 버튼·트리거 이벤트에 타임스탬프를 찍고 내부 버퍼에 쌓아 두므로, 스크립트는 편한 시점에 읽어 가면 돼요. 타임스탬프는 GetSecs 시간 기준(Screen('Flip'), PsychPortAudio, KbCheck 등과 직접 비교 가능)으로도, 박스 시간 기준(포토다이오드 빛 트리거나 전자 트리거 기준 상대 시간)으로도 받을 수 있어요. 최신 RTBox에는 디지털 트리거 입력 추가, 소리 트리거, TTL 트리거 출력 같은 기능이 더 있어요.

주의: 장치 문서상 외부 전자 펄스 포트가 TTL 트리거를 받을 수 있다고 하지만, 버전 1 시험 샘플에서는 확인되지 않았어요. 일부 TTL 장치 펄스에는 반응했지만 대부분은 감지하지 못해서, 포트가 완전히 TTL 규격을 따르지 않을 수 있고 셋업별 손질이 필요할 수 있어요.

[역주] 원문의 "boxe", "suppported", "successfull", "ressources", "seonds", "hazzle"은 각각 box, supported, successful, resources, seconds, hassle의 오타예요. 'Stop' 설명의 "no longerrecord"는 띄어쓰기 오류예요.

## 하위 명령

- `handle = PsychRTBox('Open' [, deviceID] [, skipSync=0])` — 연결된 RTBox를 열어 핸들을 돌려줘요. 기본은 모든 USB(시리얼) 포트를 스캔해 처음 찾은 박스에 연결하고, `deviceID`로 박스 이름이나 포트 이름을 지정할 수도 있어요. 박스가 하나뿐이면 이후 명령에서 handle을 []로 두거나 생략해도 돼요. `skipSync=1`이면 초기 시계 동기화를 건너뛰어요.
- `clockRatio = PsychRTBox('ClockRatio' [, handle] [, durationSecs])` — 컴퓨터 GetSecs 시계와 박스 내부 시계의 드리프트를 보정해요. `durationSecs` 기본값은 60초예요. clockRatio는 박스 시계 1초 동안 GetSecs 시간이 몇 초 흐르는지 나타내며, 이상값은 1이에요(예: 1.000009면 컴퓨터 시계가 초당 9마이크로초 빠름). 긴 세션에서는 보정 오차가 누적되므로, 긴 보정+짧은 실험, 블록마다 재보정, 시행마다 'SyncClocks', 또는 박스 시간으로 수집 후 마지막에 'BoxsecsToGetsecs'로 변환하는 방법 중 하나로 다뤄요.
- `[syncResult, clockRatio] = PsychRTBox('SyncClocks' [, handle])` — 두 시계를 동기화해요. 'ClockRatio' 중 자동 수행되며, 시행 사이마다 반복하면 회당 약 0.5~1초가 들어요. syncResult는 동기화 시점의 호스트 시간, 박스 시간, 정확도 신뢰 구간(초)이에요. 잘 동작하는 시스템은 밀리초 미만(예: 0.3ms), 시끄러운 시스템은 약 1ms, 2ms보다 나쁘면 셋업 문제를 고쳐야 해요. 기본 제약에서는 0.5초 안에 최대 오차 1.3ms 정확도에 도달하지 못하면 오류로 중단해요.
- `PsychRTBox('SyncConstraints' [, maxDurationSecs][, goodEnoughSecs][, requiredSecs][, syncMethod])` — 'SyncClocks' 제약을 바꿔요. 기본값은 maxDurationSecs 0.5초, goodEnoughSecs 0초(항상 maxDurationSecs만큼 수행), requiredSecs 0.0013초, syncMethod 1(postwrite sync; 0 = prewrite, 2 = average)이에요.
- `oldverbose = PsychRTBox('Verbosity' [, handle], verbosity)` — 드라이버 출력 수준을 정해요. 0 = 침묵, 1 = 오류만, 2 = 경고까지, 3 = 상태 정보까지(기본값), 4 = 매우 자세히예요.
- `devinfo = PsychRTBox('BoxInfo' [, handle] [, newdevinfo])` — 박스 상태·매개변수 구조체를 돌려주고 선택적으로 새 구조체를 설정해요. 주로 드라이버 디버깅·벤치마크용이에요.
- `PsychRTBox('Close', handle)` / `PsychRTBox('CloseAll')` — 특정 박스 또는 모든 박스 연결을 닫아요. CloseAll은 드라이버를 완전히 초기화하며 보통 스크립트 끝 정리에 써요.
- `oldeventspec = PsychRTBox('Enable' [, handle][, eventspec])` / `'Disable'` — 이벤트 종류 감지·보고를 켜고 꺼요. 기본은 버튼 누름만 켜져 있어요. eventspec 이름은 'press', 'release', 'pulse'(전자 트리거), 'light'(포토다이오드 빛), 'tr'(DB-9 7번 핀 스캐너 트리거), 'all'이에요. eventspec 없이 부르면 현재 켜진 이벤트 이름을 돌려줘요.
- `PsychRTBox('Start' [, handle] [, dontwaitforstart=0])` — 이벤트 감지·보고를 시작해요. 보통 반응 구간 시작에 불러요. 'Open' 직후에는 이미 보고가 켜져 있어요. 기본은 박스 확인 응답을 기다리며 16~30ms 걸릴 수 있고, `dontwaitforstart=1`이면 기다리지 않고 바로 돌아와요.
- `PsychRTBox('Stop' [, handle])` — 감지·보고를 멈춰요. 보통 반응 구간 끝에 불러요.
- `PsychRTBox('Clear' [, handle] [, syncClocks=0] [, dontRestart=0])` — 보고를 멈추고 기록된 이벤트를 지운 뒤, 원래 켜져 있었으면 다시 시작해요. 시행 시작에 지난 시행의 낡은 데이터를 버리는 용도예요. `dontRestart=1`이면 자동 재시작을 막고, `syncClocks=1`이면 시계 재동기화도 해요.
- `[time, event, boxtime] = PsychRTBox('GetSecs' [, handle] [, interTimeout=0.1] [, maxTimeout] [, maxItems=inf])` — 기록된 이벤트를 가져와요. 기본은 검사 구간 안에 도착한 이벤트를 모두 돌려주고, `maxItems`로 개수를 제한할 수 있어요. 이벤트가 없으면 기본 0.1초 기다리고, 새 이벤트가 오면 마감 시간이 그만큼 연장되며, `maxTimeout`(기본 interTimeout)이 절대 상한이에요. 이벤트 감지 후 컴퓨터 수신까지 16~32ms 걸릴 수 있어 타임아웃을 너무 작게 잡지 마세요. `time`은 호스트(GetSecs) 시간, `event`는 이벤트 이름, `boxtime`은 박스 시간 기준 같은 타임스탬프예요. 이벤트 이름 기본값은 '1'~'4'(누름), '1up'~'4up'(뗌), 'pulse', 'light', 'tr'(펌웨어 3.0 이후만), 'serial'이에요.
- `[boxtime, event] = PsychRTBox('BoxSecs', ...)` — 'GetSecs'와 같지만 타임스탬프를 박스 시간 원본으로 돌려줘요.
- `[GetSecs, Stddev] = PsychRTBox('BoxsecsToGetsecs' [, handle], boxTimes)` — 박스 시간 타임스탬프 벡터를 세션 전체 타이밍 정보로 최적 매핑해 GetSecs 시간으로 바꿔요. 가장 정확하지만 세션 끝에 불러야 의미가 있어요.
- 트리거 상대 조회: 이벤트 이름 자체를 명령으로 쓰면(예: `PsychRTBox('light', ...)`, `PsychRTBox('1')`) 그 트리거 이벤트 기준 상대 시간으로 타임스탬프를 돌려줘요. 인수 형식은 'BoxSecs'와 같아요.
- `sendTime = PsychRTBox('SerialTrigger' [, handle])` — 시리얼 포트로 소프트웨어 트리거를 보내 'serial' 이벤트로 기록해요.
- `PsychRTBox('EngageLightTrigger' [, handle])` / `'EngagePulseTrigger'` / `'EngageTRTrigger'` — 트리거 입력을 원샷 수신 상태로 걸어요. 요청 제출 직후 바로 돌아오며 실제 활성화까지 최악 5ms 걸릴 수 있어요. 트리거를 한 번 받으면 입력이 자동 비활성화돼 다음 트리거를 막는데, 이는 CRT 주사율(예: 100Hz)마다 반복되는 빛 트리거 중 첫 자극 시작 시점만 잡기 위해서예요. 'Enable'으로 한 번 켜 두면 'Start'/'Clear' 때마다 다시 활성화돼요.

[역주] 원문은 이 세 명령의 따옴표를 `PsychRTBox('EngageLightTrigger [, handle])`처럼 닫지 않은 채 적었어요. 명령 이름 뒤 따옴표가 빠진 오타로 보여요.

- `oldNames = PsychRTBox('ButtonNames' [, handle] [, newNames])` — 버튼 4개의 이름을 조회하거나 바꿔요. 기본은 '1'~'4'이고 뗌은 'up'이 붙어요. 새 이름은 서로 달라야 해요.

[역주] 원문 예시의 `PychRTBox`는 PsychRTBox의 오타예요.

- `oldIntervals = PsychRTBox('DebounceInterval' [, handle] [, debounceSecs])` — 버튼 디바운스 구간을 조회·설정해요. 스칼라 또는 버튼별 4원소 벡터로 줄 수 있고 기본값은 0.050초(50ms)예요. 구간 안의 추가 상태 변화는 무시돼요. 'ButtonDown'에는 적용되지 않아요. 펌웨어 1.3 이하에는 끌 수 없는 0.3ms 하드웨어 디바운서가 따로 있어요.
- `[oldValue] = PsychRTBox('HardwareDebounce' [, handle] [, scanNum])` — 하드웨어 디바운서 설정을 조회·설정해요. 버튼 상태가 `scanNum`번 스캔(약 67마이크로초 간격) 동안 안정돼야 유효 이벤트로 봐요. scanNum 범위는 1~255, 기본값 16사이클(1.072ms)이에요.
- `buttonState = PsychRTBox('ButtonDown' [, handle] [, whichButtons])` — 현재 버튼 상태를 디바운스 없는 원본으로 즉시 보고해요. 눌린 버튼은 1, 뗀 버튼은 0인 벡터예요. USB 버스 설계상 조회가 실제 상태보다 16~21ms 낡을 수 있어요.

[역주] 원문의 "ans"는 and의 오타예요.

- `buttonState = PsychRTBox('WaitButtonDown' [, handle] [, whichButtons])` — 지정 버튼 중 하나 이상이 눌릴 때까지 기다려요. 생략하면 모든 버튼을 검사해요.
- `PsychRTBox('WaitButtonUp' [, handle] [, whichButtons])` — 지정 버튼이 모두 뗄 때까지 기다려요.
- `[timeSent, confidence] = PsychRTBox('TTL' [, handle] [, eventCode=1])` — DB-25 포트(8번 핀이 비트 0)로 TTL을 보내요. eventCode 기본값 1, 박스 버전 5 미만은 4비트(0~15), 이후는 8비트(0~255)이며 '0011' 같은 이진 문자열도 돼요. v3.0 이후(EEG 이벤트 코드 지원) 박스에서만 동작해요.
- `[oldValue] = PsychRTBox('TTLWidth' [, handle][, widthSecs])` — TTL 펄스 폭을 초 단위로 조회·설정해요. 기본값은 0.97e-3초, 지원 범위는 0.14e-3~35e-3초이며 inf(다음 'TTL' 명령까지 유지)도 돼요. v3.0 이후만 지원하고, 버전 5.0 미만에서 DB-25 17~24번 핀 폭은 박스 내부 가변저항이 정해요.

[역주] 원문은 기본값 0.97e-3초를 "97 microseconds"라고 적었지만 0.97e-3초는 970마이크로초예요. 숫자 쪽이 맞는지는 미확인으로 남겨요.

- `[oldValue] = RTBox('TTLResting' [, handle][, newLevel])` — DB-25 1~8번 핀 TTL 극성을 조회·설정해요. 기본값 0(휴지 상태 낮음), 0이 아니면 휴지 상태가 높아요. 펌웨어 3.1 이후만 지원하고, 버전 5.0 이후에는 newLevel 두 번째 값이 17~24번 핀 극성이에요.

[역주] 원문은 이 명령만 PsychRTBox가 아닌 RTBox로 적었어요. 대체 드라이버 이름과 겹치는 표기라 어느 쪽이 맞는지는 미확인으로 남겨요.
