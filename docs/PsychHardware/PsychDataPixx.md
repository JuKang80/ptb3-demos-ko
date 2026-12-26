# PsychDataPixx — DataPixx 고수준 제어 드라이버

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (명령별 핵심 전부, 내부 콜백은 묶음)

VPixx DataPixx 장치의 고수준 제어 드라이버예요. 기본 장치 연산과 시각 자극 시작 시점의 타임스탬프 기록을 제공하고, PsychImaging과 Screen 이미지 처리 파이프라인이 DataPixx의 고정밀 비디오 표시 모드와 스테레오 모드를 설정하는 데 필요한 기능도 맡아요. 저수준 MEX 파일 Datapixx 드라이버가 있어야 동작해요. 원문은 이 의존성을 "dependend"라고 적어요.
[역주] dependent의 오타예요.

장치가 없어도 기본 코드 개발·테스트는 `PsychDataPixx('SetDummyMode', 1);`로 더미 모드에 들어가면 돼요. 시각 자극 표시 제어는 PsychImaging 도움말의 관련 절을 보라고 안내해요.

## 주요 명령

- `oldmode = PsychDataPixx('SetDummyMode' [, mode])` — mode=1이면 장치 없이 동작하는 더미 모드, 0이면 정상 모드예요. 다른 명령보다 먼저 호출해야 해요. 원문은 0 설명을 "enabled normal mode"라고 적어요.
[역주] enables가 맞는 표현으로 보여요.
- `PsychDataPixx('Open')` — 기본 설정으로 장치 연결을 열어요. 나머지 명령보다 먼저 호출해야 해요.
- `PsychDataPixx('Close')` — 연결을 닫아요. 가상 연결이 여럿 열릴 수 있고 마지막 연결이 닫히면 실제 물리 연결이 닫히며 드라이버가 리셋돼요. PsychImaging으로 연 연결은 온스크린 창이 닫힐 때 자동으로 닫히므로, 직접 Open한 경우에만 Close하면 돼요. 스크립트 마지막 명령으로 호출해요.
- `status = PsychDataPixx('GetStatus' [, newstatus])` — 드라이버 내부 상태 전체를 구조체로 가져와요. 새 상태 대입은 정말 잘 알 때만 하라고 경고해요.
- `oldmode = PsychDataPixx('LogOnsetTimestamps', mode)` — 자극 시작 시점 타임스탬프 기록 모드예요. 0=끄기(기본값), 1=다음 Screen('Flip') 또는 Screen('AsyncFlipBegin') 한 번만 기록, 2=다시 1이나 0으로 바꿀 때까지 전부 기록해요. 기록을 켜면 Flip마다 보통 최대 2~3밀리초의 추가 시간이 들어요.
- `[boxTime, getsecsTime, flipCount, currentFlipcount] = PsychDataPixx('GetLastOnsetTimestamp')` — 마지막으로 기록한 Flip의 타임스탬프를 가져와요. boxTime은 DataPixx 내부 시계, getsecsTime은 GetSecs 시계 기준 자극 시작 시점이에요. GetPreciseTime을 자주 호출해 시계를 다시 동기화하지 않으면 getsecsTime 계산이 부정확해져요. 원문은 성공 대목을 "successfull"이라고 적어요.
[역주] successful의 오타예요.
- `[getsecs, boxsecs, confidence] = PsychDataPixx('GetPreciseTime')` — 두 시계를 조회해 대응 관계와 오차 범위(confidence)를 계산하고, 호출 자체가 시계 동기화도 해요. 장치 열 때 한 번 자동 호출돼요. 원문은 "implicitely"라고 적어요.
[역주] implicitly의 오타예요.
- `log = PsychDataPixx('GetTimestampLog' [, remapPrecise = 0])` — 기록한 타임스탬프 전체를 3×n 행렬로 가져와요. 행은 각각 DataPixx 시계, GetSecs 시계, Flip 일련번호예요. remapPrecise=1이면 최대 1초까지 걸리는 정밀 보정을 써요. 보통 세션 끝에 한 번만 호출해요.
- `PsychDataPixx('ClearTimestampLog')` — 타임스탬프 로그를 지워요.
- `tgetsecs = PsychDataPixx('FastBoxsecsToGetsecs', t)` / `[tgetsecs, sd, ratio] = PsychDataPixx('BoxsecsToGetsecs', t)` — DataPixx 시계 타임스탬프를 GetSecs 시간으로 바꿔요. 빠른 쪽은 GetPreciseTime을 자주 호출할 때만 정확하고, 정밀한 쪽은 장치가 열려 있는 동안 호출해야 하며 최대 1초까지 걸릴 수 있어요. sd는 맞춤 오차의 표준편차, ratio는 두 시계 속도 차이 추정치예요.
- `PsychDataPixx('RequestPsyncedUpdate')` — 다음 자극 시작 시점에 맞춰 레지스터 블록 갱신을 요청해요. 원문은 "neccessary"라고 적어요.
[역주] necessary의 오타예요.
- `count = PsychDataPixx('FlipCount')` — 마지막으로 실행한 Flip 계열 명령의 일련번호를 반환해요.
- `PsychDataPixx('ExecuteAtFlipCount', targetFlipCount, commandString)` — 지정한 일련번호의 Flip과 동기화해 commandString을 eval로 실행해요. 빈 targetFlipCount는 다음 Flip을 뜻해요. commandString 안에 Screen 호출이나 OpenGL 명령은 금지되고, 블로킹될 수 있는 Datapixx 명령은 문제가 되며, `Datapixx('RegWrPixelSync')`와 `Datapixx('RegWrRdPixelSync')`는 엄격히 금지돼요.
- `PsychDataPixx('LoadIdentityClut', win)` — 다음 자극 시작 시점에 항등 CLUT를 올려요. 보통은 `Screen('LoadNormalizedGammaTable', win, clut, 2);`를 쓴다고 해요.
- `oldverbosity = PsychDataPixx('Verbosity' [, verbosity])` — 디버그 출력 수준을 조회·설정해요. 0=없음, 1=오류만, 2=경고 추가, 3=정보 추가, 4=매우 자세히예요.
- `oldtimeout = PsychDataPixx('PsyncTimeoutFrames' [, timeoutFrames])` — PSYNC 코드 인식 타임아웃을 비디오 주사율(refresh rate) 주기 단위로 조회·설정해요. 기본값은 5분 상당이고 1~65535 주기 사이로 바꿀 수 있어요.

보통 직접 호출하지 않는 비디오 설정 명령(`SetVideoMode`, `SetVideoHorizontalSplit`, `SetVideoVerticalStereo`, 스캐닝 백라이트·블루라인 켜기/끄기)과 내부 명령(`PerformPostWindowOpenSetup`, `CheckGPUSanity`, 숫자 인자 콜백 -1/0/1/2/3)도 있어요. 내부 명령은 PsychImaging 파이프라인과 Flip 시점에 자동으로 불려요. 원문은 버퍼 스왑을 "bufferswap"이라고 붙여 적어요.
[역주] buffer swap의 붙임 표기예요.
