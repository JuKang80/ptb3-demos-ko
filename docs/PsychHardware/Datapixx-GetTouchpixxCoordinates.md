# Datapixx('GetTouchpixxCoordinates') — TOUCHPixx 터치 좌표 읽기

- 원문: https://psychtoolbox.org/docs/Datapixx-GetTouchpixxCoordinates
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`coordinates = Datapixx('GetTouchpixxCoordinates');`

현재 터치 중인 TOUCHPixx x/y 위치를 담은 2원소 벡터를 반환해요. 각 x/y 좌표는 0~1 범위예요. 좌표 공간의 원점은 터치 패널의 왼쪽 위 모서리예요. 패널을 현재 터치하고 있지 않으면 (0,0)이 반환돼요. `SetTouchpixxStabilizeDuration`으로 최소 요구 터치 지속 시간을 지정할 수 있어요.

예제는 `Touchpixx*Demo` 파일들을 보세요.

같이 보기: `EnableTouchpixx`, `SetTouchpixxStabilizeDuration`, `SetTouchpixxLog`, `GetTouchpixxStatus`
