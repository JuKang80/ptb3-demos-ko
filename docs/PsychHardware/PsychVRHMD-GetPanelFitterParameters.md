# PsychVRHMD('GetPanelFitterParameters') — 패널 피터 필요 여부 조회

- 원문: https://psychtoolbox.org/docs/PsychVRHMD
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`needPanelFitter = PsychVRHMD('GetPanelFitterParameters', hmd);`

맞춤형 패널 피터(panel fitter) 태스크가 필요하면 `needPanelFitter`가 1이고, `PsychVRHMD('GetClientRenderingParameters', hmd)`의 `bufferSize`가 온스크린 창의 clientRect 크기를 정의해요. 패널 피터가 필요 없으면 0이에요.

[역주] 원문 "a custom panel fitter tasks"는 tasks가 단수 취급과 어긋나는 표기예요.
