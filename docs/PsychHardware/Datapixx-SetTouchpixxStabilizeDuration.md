# Datapixx('SetTouchpixxStabilizeDuration') — TOUCHPixx 좌표 안정화 시간 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetTouchpixxStabilizeDuration
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetTouchpixxStabilizeDuration', duration);`

`GetTouchpixxCoordinates`에서 터치로 인식되기 전에 TOUCHPixx 패널 좌표가 안정돼 있어야 하는 시간을 초 단위로 설정해요. 저항식 패널을 부드러운 물체(예: 손가락)로 아주 가볍게 터치하면 패널이 계산한 x/y 터치 좌표에 지터가 생길 수 있어요. `GetTouchpixxCoordinates`가 반환하는 데이터에서 이 지터를 없애려면, 측정된 x/y 좌표가 터치로 인식되기 전에 안정돼 있어야 하는 시간 구간을 지정할 수 있어요. 이 매개변수의 초기값은 0으로, 필터링되지 않은 x/y 좌표를 반환해요. 적당한 값은 0.01(10밀리초)이에요.

이 기능은 `GetTouchpixxCoordinates`가 반환하는 좌표에만 영향을 줘요. 로깅으로 반환되는 값은 절대 필터링되지 않아요. 안정화는 소프트웨어로 구현되므로, 안정화 구간 동안 `GetTouchpixxCoordinates`를 반복해서 호출해야 해요.

예제는 `Touchpixx*Demo` 파일들을 보세요.

같이 보기: `EnableTouchpixx`, `GetTouchpixxCoordinates`, `SetTouchpixxLog`, `GetTouchpixxStatus`
