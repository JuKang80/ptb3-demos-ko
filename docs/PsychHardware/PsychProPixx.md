# PsychProPixx — ProPixx 고속 표시 모드 (실험적)

- 원문: https://psychtoolbox.org/docs/PsychProPixx
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (하위 명령 핵심 전부)

ProPixx 프로젝터의 고속 표시 모드를 구동해요. 실험적 프로토타입이라 예고 없이 하위 호환이 깨지거나 다음 버전에서 완전히 제거될 수 있어요. 자기 실험에 쓰려면 함수 파일의 개인 복사본을 두거나 Psychtoolbox 업데이트 뒤 코드를 다시 쓸 각오를 하라고 경고해요. 사용법 데모로 PropixxImageUndistortionThrowaway.m을 가리켜요.

## 하위 명령

- `PsychProPixx('SetupFastDisplayMode', window, rate [, flipmethod=0][, localcalibration=none][, dogpumeasure=0])` — 고속 표시 모드를 설정해요. window는 ProPixx에 표시되는 온스크린 창 핸들이고, rate는 원하는 갱신 배율로 4면 120×4=480Hz, 12면 120×12=1440Hz예요. flipmethod는 0=표준 Screen('Flip'), 1=Screen('AsyncFlipBegin') 비동기 Flip, 2=GetTimingSamples로 타임스탬프를 나중에 가져오는 최적화된 논블로킹 Flip이에요. 방법 2가 가장 효율적이지만 Linux 오픈소스 그래픽 드라이버에서만 지원되고, 방법 1이 그다음으로 효율적이며 모든 운영체제에서 동작할 가능성이 높고, 방법 0이 가장 쉽지만 가장 비효율적일 가능성이 높아요. localcalibration은 표시 기하 보정 파일로, 보통 전역 보정이 빨라서 비워 두라고 해요. dogpumeasure=1이면 프레임당 GPU 처리 시간을 정밀 측정해 전역 변수 gpudur에 담아요.
- `image = PsychProPixx('GetImageBuffer')` — 자극을 그릴 오프스크린 창을 가져와요. QueueImage에 넘길 적절한 크기(온스크린 창의 너비·높이 절반)예요.
- `presenting = PsychProPixx('QueueImage', image [, tWhen])` — 이미지를 제시 대기열에 넣어요. 충분한 이미지가 쌓이면 최종 합성 이미지가 다음 비디오 새로고침이나 선택 인자 tWhen 시점에 제시돼요. presenting은 오프라인 타임스탬프 모드(flipmethod 2)에서는 1, 아니면 합성 이미지 시작 시점의 Flip 타임스탬프, 방금 대기열에 넣기만 했으면 0이에요. tWhen=-1이면 Flip을 자동 실행하지 않고, Flip이 필요해지면 presenting=1을 반환하므로 `presenting = PsychProPixx('Flip' [, tWhen]);`로 직접 트리거해야 해요. 이렇게 대기열 처리와 Flip을 나누면 CPU 연산과 GPU 렌더링을 겹칠 수 있어요.
- `samples = PsychProPixx('GetTimingSamples')` — Flip 타임스탬프 벡터를 반환해요. flipmethod 2(Linux)에서는 모든 제시 샘플을, 방법 0·1에서는 최근 최대 1200개 샘플을 반환해요.
- `PsychProPixx('DisableFastDisplayMode' [, plottimestamps])` — Propixx 모드를 끄고 내부 변수를 리셋해요. plottimestamps=1이면 프레임 제시 소요 시간과 GPU 렌더 시간 측정값을 그래프로 그려요.

원문은 제품명을 Propixx와 ProPixx로 섞어 적어요.
[역주] 대문자 P 표기가 일정하지 않아요.
