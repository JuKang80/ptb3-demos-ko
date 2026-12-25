# Datapixx('EnableTouchpixx') — TOUCHPixx 터치 패널 활성화

- 원문: https://psychtoolbox.org/docs/Datapixx-EnableTouchpixx
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnableTouchpixx' [, touchPanelMode=0]);`

TOUCHPixx 터치 패널 하드웨어 하위 시스템을 활성화해요. TOUCHPixx는 저항식 터치 패널이나 정전식 터치 패널이에요. `touchPanelMode` 기본값은 0으로, 저항식 터치 패널용 값이에요. 정전식 터치 패널이면 1로 설정하세요. VPixx Technologies가 설계한 맞춤 하드웨어 컨트롤러가 구동해요. 컨트롤러는 5kHz보다 빠르게 패널을 폴링하며 패널 누름을 기다려요. 누름이 감지되면 `GetTouchpixxCoordinates`로 X, Y 좌표를 읽을 수 있어요. 로깅이 활성화돼 있으면 터치 시간 태그가 좌표와 함께 로그 버퍼에 저장돼요. 연속 로깅이 활성화돼 있으면 시간 태그와 좌표가 200Hz로 잇달아 기록돼요. 패널 압력이 해제되면 마지막 시간 태그와 (0,0) 좌표가 기록돼요.

TOUCHPixx 하위 시스템은 디지털 입력 자원 일부를 써요. 특히 TOUCHPixx 로깅은 디지털 입력 로깅과 동시에 쓸 수 없어요.

예제는 `Touchpixx*Demo` 파일들을 보세요.

같이 보기: `DisableTouchpixx`, `GetTouchpixxCoordinates`, `SetTouchpixxStabilizeDuration`, `SetTouchpixxLog`, `GetTouchpixxStatus`
