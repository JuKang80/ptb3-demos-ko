# CedrusResponseBox — Cedrus 반응 박스 인터페이스

- 원문: https://psychtoolbox.org/docs/CedrusResponseBox
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

Cedrus 반응 버튼 박스(RB 530~830 및 XID 프로토콜 호환 모델)용 인터페이스예요. 시리얼 링크나 시리얼을 흉내 내는 USB로 연결하고, 연결 수립·일부 파라미터 제어·버튼 상태와 버튼 누름 타임스탬프 조회를 맡아요.

## 한계와 신뢰성 경고

기능은 주로 버튼 조회(RJ-45 커넥터 상태 조회 포함)와 타임스탬프, 내장 타이머 제어에 한정돼요. TTL 포트 기본 설정은 지원하지만 버튼 디바운스 시간 같은 설정은 아직 없어요. 원문은 Cedrus 박스와의 통신이 자주 불안정하다고 강하게 경고해요. 운영체제·드라이버·구현을 바꿔도 재현됐고, 스크립트를 여러 번 재시작해야 연결되는 일이 있을 수 있으며, Cedrus에 문의했지만 해결이나 답변이 없었다고 해요. 결론은 "신뢰할 수 있고 편한 반응 박스를 찾는다면 Cedrus 장치는 사지 마세요"예요.

[역주] 원문의 "fucntions"는 functions의 오타예요.

## 초기화·종료 (느리므로 스크립트 시작/끝에 한 번씩)

- `handle = CedrusResponseBox('Open', port [, lowbaudrate])` — 이름으로 지정한 시리얼 포트에 연결해요. 포트 이름은 OS마다 달라요(Windows 'COM2', macOS '/dev/cu.usbserial-XXXXX', Linux '/dev/ttyS0'·'/dev/ttyUSB0'). 기본 속도는 115200 Baud이고 박스의 DIP 스위치가 모두 'down'이어야 해요. `lowbaudrate`를 1로 주면 56 kBaud로 낮춰요. 통신 드라이버는 기본이 IOPort예요.
- `CedrusResponseBox('Close', handle)` / `('CloseAll')` — 연결을 닫아요. 닫은 뒤 handle은 무효예요.
- `dev = CedrusResponseBox('GetDeviceInfo', handle)` — 장치 정보 구조체를 반환해요. Name, VersionMajor/Minor(펌웨어), productId('Lumina'·'VoiceKey'·'RB response pad'), modelId('RB-530' 등), port가 들어 있고, 타이밍 진단용 roundtriptime·roundtripstddev·rttresetdelay도 있어요. rttresetdelay가 3 ms를 넘으면 측정 시간을 믿기 어렵다는 뜻이에요.

[역주] 원문의 "accross"는 across의 오타예요.

## 스크립트 안에서 쓰는 빠른 명령

- `('ClearQueues', handle)` — 큐를 비우고 대기 중 데이터를 버려요.
- `[status = ] ('FlushEvents', handle)` — 대기 중 이벤트를 비워요. 시행 시작 전에 오래된 누름/뗌 이벤트를 치우는 용도예요. 선택 출력 status는 3행×8열 행렬로, 1행은 버튼, 2행은 RJ-45 TTL 라인, 3행은 VoiceKey 상태예요.
- `evt = ('GetButtons', handle)` — 큐에 있는 다음 버튼 누름/뗌 이벤트를 반환하고, 없으면 빈 evt를 반환해요. evt 필드는 raw, port(0=버튼·스캐너 트리거, 1=RJ-45 TTL, 2=음성키), action(1=누름/높음/음성 시작, 0=뗌/낮음/음성 종료), button(1~8), buttonID('top'·'left' 등, RB-530에서만 의미 있음), rawtime(반응시간 타이머 리셋 이후 초, ms 해상도)이에요. rawtime은 PTB의 다른 타임스탬프와 직접 비교할 수 없어요.
- `evt = ('WaitButtons', handle)` — GetButtons와 같지만 이벤트가 올 때까지 기다려요.
- `evt = ('WaitButtonPress', handle)` — 누름만 기다리고 뗌 이벤트는 버려요.
- `evt = ('GetBaseTimer', handle [, nSamples=1])` — 박스 기본 타이머를 조회해요. evt.basetimer, evt.ptbreceivetime(GetSecs 기준 수신 시각), 가능하면 evt.ptbtime(GetSecs 시간으로 변환한 값)이 들어요. 대기 중 이벤트는 자동으로 버려져요.
- `resetTime = ('ResetRTTimer', handle)` — 반응시간 타이머를 0으로 리셋해요. evt.ptbtime을 쓰면 필요 없고, 리셋 명령 전송 지연을 정확히 잴 수 없어 가장 신뢰할 만한 방법은 아니에요.
- `slope = ('GetBoxTimerSlope', handle)` — 컴퓨터 시계와 장치 시계의 드리프트 비율을 계산해요. Open 후 오래 기다릴수록 정확해요.
- `roundtrip = ('RoundTripTest', handle)` — 왕복 지연을 100회 측정해 표본 벡터를 반환해요. Open 때 자동으로 수행돼 보통은 필요 없어요.

[역주] 원문의 "onse"(voice onset), "occured", "neccessary", "tox"(box)는 오타예요. 또 FlushEvents 설명의 "CB-530"은 문맥상 RB-530의 오기로 보여요.

## RJ-45 액세서리 커넥터

- `[currentMode] = ('SetConnectorMode', handle [, mode])` — 모드를 설정하거나 조회해요. 'GeneralPurpose'(핀 입출력을 자유롭게 프로그래밍), 'ReflectiveContinuous'(라인이 버튼 상태를 반영), 'ReflectiveSinglePulse'(누를 때 펄스 1회), 'ReflectiveDoublePulse'(누를 때와 뗄 때 각 1회) 중 하나예요.
- `('SetOutputLineLevels', handle, outlevels)` — 0/1 여덟 개 벡터로 출력 라인 상태를 정해요. GeneralPurpose 모드에서만 유효해요.
- `('DefineInputLinesAndLevels', handle, inputlines, logiclevel, debouncetime)` — 입력 라인을 지정하고(나머지는 출력), 기본 TTL 수준과 디바운스 시간(ms)을 정해요.
- `inputLines = ('ReadInputLines', handle)` — 입력 라인 현재 상태를 0/1 여덟 개 벡터로 읽어요. 대기 중 이벤트는 버려져요.
