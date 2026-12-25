# Datapixx('DisablePropixxGcdShiftHardware') — GCD 이동을 소프트웨어로 제어하기

- 원문: https://psychtoolbox.org/docs/Datapixx-DisablePropixxGcdShiftHardware
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('DisablePropixxGcdShiftHardware');`

시선 조건부(Gaze Contingent) 디스플레이 이동을 소프트웨어로 제어할 수 있게 하는 명령이에요. 이 모드에서는 이동 값을 해당 함수들로 설정해야 해요.

[역주] 명령 이름은 Disable인데 원문 첫 문장은 "Enables ... to be controlled via software"로, 소프트웨어 제어를 켠다고 적혀 있어요. "Contigent"와 "approriate"(appropriate) 오타도 원문 그대로예요. 같이 보기의 `SetPropixxGcdshift`는 대소문자가 다른 명령들과 다르고, `GetPropixxGcdShfit`는 Shift의 철자가 뒤바뀌어 있어요. 실제 명령 이름은 미확인이라 원문 표기를 남겨요. 같이 보기에는 자기 자신인 `DisablePropixxGcdShiftHardware`도 들어 있어요.

예시는 `PROPixxGCDDemo.m`을 참고하라고 안내해요.

같이 보기: `SetPropixxGcdshift`, `GetPropixxGcdShfit`, `DisablePropixxGcdShiftHardware`
