# Datapixx('EnableGcdShiftHardwareBridge') — 눈 위치를 PROPixx로 보내기 켜기

- 원문: https://psychtoolbox.org/docs/Datapixx-EnableGcdShiftHardwareBridge
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnableGcdShiftHardwareBridge');`

컨트롤러가 눈 위치를 PROPixx로 보낼 수 있게 켜는 명령이에요. 눈 위치는 비디오 신호를 타고 각 수평 라인 끝에서 전송돼요. 모드도 함께 골라야 해요.

[역주] 원문은 "at the end of very horizontal lines"로 적혀 있어 every(각)의 오타로 보여요. 모드 선택 명령은 본문에 `SetHardwareBridgeMode`라고 적혀 있는데, 실제 단독 페이지 이름은 `SetGcdShiftHardwareMode`예요. 같이 보기도 `SetHardwareBridgeMode`로 링크돼 있어 실제 명령 이름은 미확인이라 원문 표기를 남겨요.

예시는 `PROPixxGCDDemo.m`을 참고하라고 안내해요.

같이 보기: `DisableGcdShiftHardwareBridge`, `SetHardwareBridgeMode`
