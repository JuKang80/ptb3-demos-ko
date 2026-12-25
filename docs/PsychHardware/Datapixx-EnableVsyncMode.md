# Datapixx('EnableVsyncMode') — Vsync 모드 켜기

- 원문: https://psychtoolbox.org/docs/Datapixx-EnableVsyncMode
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnableVsyncMode');`

디지털 출력 23번에 Vsync 모드를 켜요.

[역주] 원문 첫 문장은 "Turns on the Vsync mode for on digital out 23"으로, "for on" 표기가 어색해요. 뜻은 디지털 출력 23번에 켠다는 것으로 읽어요.

VSync 모드는 그래픽 카드의 VSYNC 신호를 디지털 출력 23번(핀 25)으로 보내요. 픽셀 모드가 켜져 있으면 픽셀 모드가 우선해요.

[역주] 원문 "graphic card"와 "willtake"(붙어 있음)는 각각 "graphics card", "will take"의 오타로 보여요.

같이 보기: `DisablePixelMode`, `DisableVsyncMode`
