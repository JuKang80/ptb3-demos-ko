# DatapixxAudioKey — DataPixx 오디오 키/보이스 키 (프로토타입)

- 원문: https://psychtoolbox.org/docs/DatapixxAudioKey
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (하위 명령 핵심 전부)

DataPixx 오디오 키/보이스 키의 프로토타입 구현이에요. Datapixx에서 오디오를 녹음하되 선택적으로 시각 자극 시작 시점에 동기화하고, 오디오 신호 시작 시점을 단순하지만 정밀하게 타임스탬프로 기록할 수 있어요. 실험적 개념 검증 프로토타입이라 이름·동작·인터페이스가 예고 없이 바뀔 수 있어요.

## 하위 명령

- `DatapixxAudioKey('Open' [, sampleRate][, lrMode][, inputJack][, inputGain])` — 녹음용 오디오 시스템을 열어요. 실행 중인 오디오 수집은 멈춰요. sampleRate는 8000Hz~96kHz 사이, lrMode는 0=모노(좌우 평균), 1=왼쪽만, 2=오른쪽만, 3=스테레오예요. inputJack은 1=마이크, 2=라인 입력이고, 지정하지 않았고 미리 선택된 입력도 없으면 마이크가 기본값이에요. 원문은 상한을 "96Khz"라고 적어요.
[역주] kHz의 대소문자 표기예요.
- `DatapixxAudioKey('Close')` — 실행 중인 수집을 멈춘 뒤 오디오 하위 시스템을 닫아요.
- `[startTimeBox, startTimeGetSecs] = DatapixxAudioKey('CaptureNow' [, maxDurationSecs=30][, startOffsetSecs=0][, bufferBaseAddress=20e6][, numBufferFrames=maxScheduleFrames])` — 오디오 캡처를 즉시 시작해요. startTimeBox는 Datapixx 시계, startTimeGetSecs는 GetSecs 시간으로 바꾼 캡처 시작 타임스탬프예요. startOffsetSecs만큼 시작을 늦출 수 있고, maxDurationSecs가 캡처 시간 상한이에요(기본 30초). 가능하면 합리적인 상한을 지정하라고 해요. 버퍼 주소·크기는 가능하면 기본값을 두라고 해요.
- `DatapixxAudioKey('CaptureAtFlip' [, flipCount=next][, maxDurationSecs=30][, startOffsetSecs=0][, bufferBaseAddress=20e6][, numBufferFrames=maxScheduleFrames])` — 미래 Screen('Flip') 또는 Screen('AsyncFlipBegin')의 자극 시작 시점에 동기화해 캡처 시작을 예약해요. flipCount를 생략하거나 0이나 []로 주면 다음 Flip에서, 아니면 지정한 일련번호의 Flip에서 시작해요. 현재 flipCount는 PsychDataPixx('FlipCount')로 조회해요. 미래에 일어날 일이라 시작 타임스탬프는 반환하지 않아요. 원문은 조회 함수를 "PsychDatapixx"라고 적어요.
[역주] PsychDataPixx의 대소문자 오표기예요.
- `[audiodata, onsetTimeSecs] = DatapixxAudioKey('GetResponse' [, amountSecs=current][, blocking=1][, stopCapture=0])` — 실행 중인 캡처에서 오디오 데이터를 가져와요. 캡처 시작 전이나 Flip이 임박하기 전에 부르면 오류가 나요. amountSecs를 지정했는데 아직 데이터가 부족하면 blocking=1(기본값)일 때 기다리고, 0이면 빈 []를 반환해 나중에 재시도하게 해요. stopCapture=1이면 캡처를 멈추고 기본값 0이면 계속 둬요. audiodata는 모노면 1행, 스테레오면 2행이며 값 범위는 [-1, 1]이에요. onsetTimeSecs는 TriggerLevel로 정한 음량 수준을 처음 넘은 시점, 즉 참가자 음성 반응 시작 같은 지점까지의 시간이에요. 원문은 반환 구문에 없는 readOffset도 설명해요.
[역주] readOffset은 위 호출 구문의 반환값 목록에 없어서 실제 반환 여부는 미확인이에요.
- `oldLevel = DatapixxAudioKey('TriggerLevel' [, newLevel])` — 오디오 시작 시점 타임스탬프용 트리거 임계 수준을 조회·설정해요. 수준은 0~1 사이, 기본값은 최대 신호 강도의 10%인 0.1이에요.
- `DatapixxAudioKey('AutoTriggerLevel', silenceSecs)` — 트리거 임계 수준을 자동 선택해요. 캡처 시작 뒤 실제 신호 없이 잡음만 있는 침묵 구간이 필요하고, 그 최소 길이를 silenceSecs로 줘요(예: 1.5초). 그 구간의 가장 큰 샘플보다 10% 큰 값을 트리거 수준으로 써요.
- `DatapixxAudioKey('StopCapture')` — 오디오 캡처를 가능한 한 빨리 멈춰요.
