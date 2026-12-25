# Datapixx('EnablePropixxGcdShiftHardware') — GCD 이동을 하드웨어로 제어하기

- 원문: https://psychtoolbox.org/docs/Datapixx-EnablePropixxGcdShiftHardware
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnablePropixxGcdShiftHardware');`

시선 조건부(Gaze Contingent) 디스플레이 이동을 하드웨어로 제어할 수 있게 켜는 명령이에요. 이 모드에서는 이동 값이 디지털 입력이나 아날로그 입력에서 와야 해요. PROPixx가 그 데이터를 받을 수 있도록 하드웨어 브리지 같은 수단도 함께 켜야 해요.

[역주] 원문은 "Gaze Contigent"로 Contingent의 n이 빠져 있어요. 같이 보기의 `EnablePropixxGcdShiftHardwareBridge`는 Datapixx 개요 페이지 목록의 `EnableGcdShiftHardwareBridge`와 이름이 달라요. 어느 이름이 실제 명령인지는 미확인이라 둘 다 남겨요.

예시는 `PROPixxGCDDemo.m`을 참고하라고 안내해요.

같이 보기: `DisablePropixxGcdShiftHardware`, `EnablePropixxGcdShiftHardwareBridge`
