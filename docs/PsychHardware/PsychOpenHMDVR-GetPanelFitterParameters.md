# PsychOpenHMDVR('GetPanelFitterParameters') — 패널 피터 필요 여부 조회

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`needPanelFitter = PsychOpenHMDVR('GetPanelFitterParameters', hmd);`

사용자 지정 패널 피터(panel fitter) 태스크가 필요하면 `needPanelFitter`가 1이에요. 이 경우 `PsychVRHMD('GetClientRenderingParameters', hmd)`의 `bufferSize`가 온스크린 창의 clientRect 크기를 정해요. 패널 피터가 필요 없으면 0이에요.

[역주] 원문은 "a custom panel fitter tasks is needed"로 tasks가 복수형이에요. 또 bufferSize 출처를 PsychOpenHMDVR이 아닌 PsychVRHMD의 GetClientRenderingParameters로 적었어요.
