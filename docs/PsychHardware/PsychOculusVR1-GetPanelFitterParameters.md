# PsychOculusVR1('GetPanelFitterParameters') — 패널 피터 필요 여부 조회

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`needPanelFitter = PsychOculusVR1('GetPanelFitterParameters', hmd);`

사용자 지정 패널 피터 태스크가 필요하면 `needPanelFitter`가 1이고, `PsychVRHMD('GetClientRenderingParameters', hmd)`의 `bufferSize`가 온스크린 창의 `clientRect` 크기를 정의해요. 패널 피터가 필요 없으면 `needPanelFitter`는 0이에요.

[역주] 원문에 "a custom panel fitter tasks"(tasks 복수형) 표기가 있고, `bufferSize` 출처를 이 드라이버가 아닌 `PsychVRHMD`로 적고 있어요. 복사 오류인지 실제 호출 대상인지는 미확인이에요.
