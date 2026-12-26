# ResponsePixx('GetLoggedResponses') — 기록된 버튼 반응 가져오기

- 원문: https://psychtoolbox.org/docs/ResponsePixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`[buttonStates, transitionTimesSecs, underflows] = ResponsePixx('GetLoggedResponses' [, numberResponses=current][, blocking=1][, timeout=inf]);`

실행 중인 로깅 작업에서 기록된 버튼 반응을 가져오려고 시도해요. ResponsePixx('StartNow')로 로깅을 시작했거나 ResponsePixx('StartAtFlip')으로 특정 flipCount에 시작을 예약하고 그 Flip이 임박했을 때, 즉 해당 Flip 명령을 이미 호출한 뒤에만 이 함수를 호출해요. 너무 일찍 호출하면 오류가 나요.

선택 인자 `numberResponses`는 정확히 그 개수만큼의 버튼 전이를 반환하라고 드라이버에 요청해요. 기본값으로는 호출 시점에 있는 만큼 반환해요. `numberResponses`를 지정했는데 요청한 양이 아직 없으면 선택 플래그 `blocking`이 동작을 정해요. 1(기본값)이면 지정한 양이 모일 때까지 기다리고, 0이면 빈 [] 반환 인자로 돌아와 나중에 다시 시도할 수 있어요. `blocking`이 설정되면 드라이버는 최대 `timeout`초까지 반응을 기다린 뒤 그래도 반환해요. 기본 타임아웃은 무한대예요.

`buttonStates`는 n행 5열 행렬이에요. n번째 행은 n번째 버튼 상태 전이 뒤의 버튼 상태를 인코딩하고, 각 열은 버튼 하나의 눌림·놓임 상태를 인코딩해요. 즉 j번째 열은 j번째 버튼의 상태예요.
[역주] 원문은 5열이라고 적어요. 'Open'의 nrButtons를 5가 아닌 값으로 바꿨을 때 열 수가 어떻게 되는지는 미확인이에요.

0은 버튼을 놓은 상태, 1은 버튼을 누른 상태예요. 버튼을 눌렀다 놓으면 전이 행이 두 개 생겨요. 하나는 누른 뒤의 buttonState, 다른 하나는 놓은 뒤의 상태예요. ResponsePixx는 디바운싱 알고리즘으로 30밀리초 시간 창 안의 여러 전이를 걸러내요.

`transitionTimesSecs`는 해당 버튼 상태가 바뀐 시점의 Datapixx 시계 시간 타임스탬프 벡터예요. i번째 원소는 `buttonStates` 벡터의 i번째 원소가 그 시점의 버튼 상태 변화로 기록된 시간에 대응해요. 이 박스 타임스탬프를 GetSecs 타임스탬프로 변환하는 방법은 PsychDataPixx 도움말을 보라고 해요.

`underflows`는 로깅 버퍼가 언더플로한 횟수예요. 이는 버튼 이벤트를 잃었거나 손상됐음을 나타내요. 원문은 이 대목을 "This indicated lost or corrupted button events"라고 적어요.
[역주] indicates가 맞는 표현으로 보여요.

두 번의 'GetLoggedResponses' 호출 사이에 참가자가 이벤트 버퍼가 담을 수 있는 것보다 많은 버튼을 눌렀을 때만 일어나야 해요. 버퍼 크기는 'Open' 시점에 `numSamples` 매개변수로 정할 수 있지만, 기본값은 넉넉한 1000개 버튼 이벤트예요.
