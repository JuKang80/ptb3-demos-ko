# ResponsePixx — ResponsePixx 반응 버튼 박스 제어

> 📘 원문 번역본: [ResponsePixx — 원문 충실 번역](../../docs-full-ko/PsychHardware/ResponsePixx.md)

- 원문: https://psychtoolbox.org/docs/ResponsePixx
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (하위 명령 핵심 전부)

ResponsePixx 반응 버튼 박스를 제어하고 사용해요. 버튼 이벤트를 기록할 수 있고, 버튼 반응 로깅의 시작·종료와 버튼 조명(켜기/끄기와 밝기) 제어를 즉시 하거나 Screen('Flip') 명령에, 즉 시각 자극 시작 시점에 동기화해 할 수 있어요.

기본값으로는 버튼 5개짜리 ResponsePixx 반응 박스를 지원해요. 다른 버튼 수가 필요하면 'Open' 하위 함수의 'nrButtons' 매개변수를 지정해요. Datapixx의 처음 16개 디지털 입력 핀을 스캔할 수 있어 nrButtons는 최대 16까지 가능하고, 예를 들어 직접 만든 반응 박스도 제어할 수 있어요. 마지막 8개 입력 핀은 타임스탬프가 찍힌 버튼 조회에는 쓸 수 없고 대신 ResponsePixx 장치의 버튼 조명을 구동하는 데 써요. 원문은 쓸 수 없다는 말을 "useable"이라고 적어요.
[역주] usable의 오타예요.

주의: 'StartNow'/'StopNow' 명령과 'StartAtFlip'/'StopAtFlip' 명령을 섞어 쓰지 마세요. 동작할 수는 있지만 잘못 써서 아주 "재미있는" 버그를 만들 여지가 있어요.

시각 자극에 대한 반응 시간 측정에는 PsychDataPixx 드라이버의 타임스탬프 로깅 함수로 Datapixx 시계 시간 타임스탬프를 얻는 방법을 보라고 해요. 호스트 시계 기준 GetSecs 시간으로 평소의 Screen('Flip')이나 PsychPortAudio 자극 시작 시점 타임스탬프를 써서 반응 시간을 계산할 수도 있고, 그쪽이 더 편할 수도 있어요. 다만 그 경우 시계 드리프트 보정으로 좋은 정밀도를 얻는 방법에 대한 주석을 ResponsePixx 하위 함수 도움말과 PsychDataPixx 도움말에서 읽고 이해하라고 해요. 특히 PsychDataPixx('GetPreciseTime')와 PsychDataPixx('BoxsecsToGetsecs')를 보라고 해요.

## 버튼 매핑

휴대용 ResponsePixx 장치에서 버튼 벡터 원소 [1,2,3,4,5]는 [빨강, 노랑, 초록, 파랑, 흰색]이에요.

## 하위 명령

- `ResponsePixx('Open' [, numSamples=1000][, bufferBaseAddress=12e6][, nrButtons=5])` — 버튼 반응 수집을 위해 ResponsePixx를 열어요. DataPixx의 24비트 디지털 입력 포트를 ResponsePixx 반응 버튼 박스의 버튼 반응을 받고 그 박스의 버튼 조명을 구동하도록 설정해요. 디지털 입력의 버튼 디바운싱을 켰어요. 원문은 이 문장을 "Enabled button debouncing"이라고 적어요.
[역주] Enables 같은 현재형이 자연스러운데 원문은 과거형 Enabled로 적혀 있어요.
  선택 인자 numSamples는 기록할 버튼 전이의 최대 개수이고 생략하면 1000이에요. 원문은 버퍼 주소 인자를 본문에서 "bufferBasAddress"라고 적어요. 제공하면 Datapixx 내부 로깅 버퍼의 메모리 시작 주소이고 생략하면 12e6이에요.
[역주] 호출 구문의 bufferBaseAddress에서 e가 빠진 오타예요.
  nrButtons는 조회할 버튼 수예요. DataPixx의 처음 16개 TTL 입력으로 최대 16개까지 가능하지만 기본값은 현재 ResponsePixx 장치가 지원하는 최대인 5개예요. 이 함수는 반응 로깅을 시작하지 않아요. 수집 시작은 'StartNow'나 'StartAtFlip', 종료는 'StopNow'나 'StopAtFlip'을 불러요.
- `ResponsePixx('Close')` — 실행 중인 로깅 작업을 멈춘 뒤 ResponsePixx를 닫아요. 버튼 조명을 끄고 Datapixx의 디지털 입력 포트를 초기화해요.
- `[startTimeBox, startTimeGetSecs] = ResponsePixx('StartNow' [, clearLog=0][, buttonLightState][, buttonLightIntensity])` — 버튼 반응 수집을 즉시(시스템에서 가능한 최소 지연으로) 시작해요. 저장된 버튼 반응을 새 반응 로깅 전에 모두 버리려면(예: 새 시행 시작) clearLog 플래그를 1로 둬요. buttonLightState 벡터로 버튼 조명의 켜짐/꺼짐 상태를 정할 수 있어요. 예를 들어 [0,1,0,0,1]이면 버튼 2와 5 안의 조명을 켜고 버튼 1, 3, 4의 조명을 꺼요. 기본값으로는 조명 상태를 바꾸지 않아요. buttonLightIntensity는 0.0~1.0 범위로 조명 밝기를 제어해요. startTimeBox는 수집이 실제로 시작된 Datapixx 시계 시간 타임스탬프이고, 두 번째 반환값 startTimeGetSecs는 같은 타임스탬프를 Psychtoolbox GetSecs() 시간으로 바꾼 값이에요. 더 정밀한 사후 변환은 PsychDataPixx의 적절한 변환 함수로 startTimeBox를 GetSecs() 시간으로 바꾸라고 해요. 로깅이 이미 시작된 상태에서도 저장된 반응 로그를 비우거나 조명 상태만 바꾸려고 여러 번 부를 수 있어요.
- `ResponsePixx('StartAtFlip' [, flipCount=next][, clearLog=0][, buttonLightState][, buttonLightIntensity])` — 미래 Screen('Flip') 또는 Screen('AsyncFlipBegin') 명령의 시각 자극 시작 시점에 동기화해 반응 수집 시작을 예약해요. 첫 선택 매개변수 flipCount를 빼면 모든 매개변수가 'StartNow'와 같아요. flipCount는 어느 Flip에서 수집을 시작할지 정해요. 생략하거나 0이나 []로 두면 다음 Flip 명령에서, 아니면 지정한 flipCount의 Flip 명령에서 시작해요. 현재 flipCount는 PsychDatapixx('FlipCount')로 조회해요. 원문은 조회 함수를 "PsychDatapixx"라고 적어요.
[역주] PsychDataPixx의 대소문자 오표기예요.
  예를 들어 flipCount를 현재값 + 10으로 두면 지금부터 열 번째 Flip 명령에서 수집이 시작돼요. 수집이 미래에 일어나 타임스탬프도 미래에만 얻을 수 있어 시작 타임스탬프는 반환하지 않아요.
- `[stopTimeBox, stopTimeGetSecs] = ResponsePixx('StopNow' [, clearLog=0][, buttonLightState][, buttonLightIntensity])` — 버튼 반응 수집을 즉시(시스템에서 가능한 최소 지연으로) 멈춰요. 선택 인자의 의미는 'StartNow'를 보라고 해요. 로깅이 이미 멈춘 상태에서도 저장된 반응 로그를 비우거나 조명 상태만 바꾸려고 여러 번 부를 수 있어요.
- `ResponsePixx('StopAtFlip' [, flipCount=next][, clearLog=0][, buttonLightState][, buttonLightIntensity])` — 미래 Screen('Flip') 또는 Screen('AsyncFlipBegin') 명령의 시각 자극 시작 시점에 동기화해 반응 수집 종료를 예약해요. 매개변수 의미는 'StartAtFlip'을 보라고 해요.
- `[buttonStates, transitionTimesSecs, underflows] = ResponsePixx('GetLoggedResponses' [, numberResponses=current][, blocking=1][, timeout=inf])` — 실행 중인 로깅 작업에서 기록된 버튼 반응을 가져오려고 해요. 'StartNow'로 로깅을 시작했거나 'StartAtFlip'으로 특정 flipCount 시작을 예약하고 Flip이 임박했을 때, 즉 그 Flip 명령을 이미 부른 뒤에만 불러요. 너무 일찍 부르면 오류가 나요. numberResponses는 정확히 그만큼의 버튼 전이를 반환하라고 요청해요. 기본값으로는 호출 시점에 있는 만큼 반환해요. numberResponses를 지정했는데 아직 부족하면 blocking 플래그가 동작을 정해요. 1(기본값)이면 지정한 양이 준비될 때까지 기다리고, 0이면 빈 [] 반환값으로 돌아와 나중에 재시도하게 해요. blocking이 켜져 있으면 최대 timeout초까지 기다린 뒤 그래도 반환해요. 기본 타임아웃은 무한이에요. buttonStates는 n×5 행렬로, n번째 행은 n번째 버튼 상태 전이 뒤의 버튼 상태를 부호화해요. 각 열은 버튼 하나의 눌림/놓임 상태를 부호화해 j번째 열이 j번째 버튼 상태예요. 0은 버튼 놓임, 1은 버튼 눌림이에요. 버튼을 눌렀다 놓으면 전이 행이 두 개 생겨요. 하나는 누른 뒤 상태, 다른 하나는 놓은 뒤 상태예요. ResponsePixx는 디바운싱 알고리즘으로 30밀리초 시간 창 안의 여러 전이를 걸러내요. transitionTimesSecs는 해당 버튼 상태가 바뀐 Datapixx 시계 시간 타임스탬프 벡터예요. i번째 원소는 buttonStates의 i번째 원소가 그 시점의 버튼 상태 변화로 기록된 시간에 대응해요. 박스 타임스탬프를 GetSecs() 타임스탬프로 바꾸려면 PsychDataPixx 도움말을 보라고 해요. underflows는 로깅 버퍼가 언더플로한 횟수로, 잃어버리거나 손상된 버튼 이벤트를 뜻해요. 'GetLoggedResponses' 두 호출 사이에 참가자가 이벤트 버퍼 용량보다 많이 버튼을 눌렀을 때만 일어나야 해요. 버퍼 크기는 'Open' 시점에 numSamples 매개변수로 고를 수 있고 기본값은 넉넉한 버튼 이벤트 1000개예요.
- `[buttonStates, boxTimeSecs, getsecsTimeSecs] = ResponsePixx('GetButtons')` — 반응 박스 버튼 상태를 즉시 조회해요. 현재 상태를 buttonStates에, 조회 시점의 박스 시간과 GetSecs 시간 타임스탬프를 boxTimeSecs와 getsecsTimeSecs에 반환해요.
