# Datapixx('ReadTouchpixxLog') — TOUCHPixx 로그 버퍼에서 터치 데이터 읽기

- 원문: https://psychtoolbox.org/docs/Datapixx-ReadTouchpixxLog
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[logCoords, logTimetags, underflow] = Datapixx('ReadTouchpixxLog' [, numFrames]);`

Datapixx 내부 로그 버퍼에서 TOUCHPixx 터치 패널 활동을 로컬 호스트로 올려받아요.

- `numFrames`는 올려받을 프레임 수로, `GetTouchpixxStatus`가 반환하는 `newLogFrames`를 넘으면 안 돼요. `numFrames` 인자가 없으면 `ReadTouchpixxLog`는 남은 기록 데이터를 전부 반환해요.
- `logCoords`는 x/y 터치 좌표를 담은 2행짜리 2차원 배열로, 터치 데이터 하나마다 열이 하나씩 있어요. x/y 좌표는 각각 0에서 1 사이예요. 좌표 공간의 원점은 터치 패널의 왼쪽 위 모서리예요. 패널 터치가 멈추면 (0,0)이 반환돼요.
- `logTimetags`는 획득 타임태그의 행 벡터로, logData에서 대응하는 터치나 해제가 언제 일어났는지 나타내요.

[역주] 원문은 반환 배열을 `logCoords`라고 정의하면서 타임태그 설명에서는 `logData`라고 적었어요. 같은 데이터를 가리키는 표기 차이로 보여요.

타임태그는 Datapixx 전원이 켜진 뒤 지난 시간을 배정밀도 초 단위로 나타내요. 반응 시간은 자극 시작 시점에 `SetMarker()`를 호출한 뒤, 기록된 타임태그에서 `GetMarker()`를 빼서 계산할 수 있어요.

- `underflow`는 `ReadTouchpixxLog` 호출이 프레임을 너무 많이 읽으면 1로 설정돼요. `GetTouchpixxStatus`가 반환하는 `newLogFrames` 필드는 `ReadTouchpixxLog`로 읽을 수 있는 최대 프레임 수예요. 이보다 많이 읽으면 언더플로가 일어나 기록 데이터에 오류가 생겨요. 언더플로 플래그를 반환하는 것에 더해, `GetTouchpixxStatus`가 반환하는 `numLogUnderflows` 필드도 늘어납니다.

예제는 `Touchpixx*Demo` 파일들을 보세요.

같이 보기: `EnableTouchpixx`, `GetTouchpixxCoordinates`, `SetTouchpixxLog`, `StartTouchpixxLog`, `StopTouchpixxLog`, `EnableTouchpixxLogContinuousMode`, `GetTouchpixxStatus`
