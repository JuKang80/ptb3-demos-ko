# PsychOculusVR1('OpenWindowSetup') — 창 열기 직전 특수 파라미터 계산

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`[winRect, ovrfbOverrideRect, ovrSpecialFlags, ovrMultiSample, screenid] = PsychOculusVR1('OpenWindowSetup', hmd, screenid, winRect, ovrfbOverrideRect, ovrSpecialFlags, ovrMultiSample);`

특정 HMD에 필요한 대로 주어진 입출력 인자의 특수 오버라이드 파라미터를 계산해요. `Screen('OpenWindow')` 명령이 실행되기 바로 전에 필요한 다른 준비 단계도 수행해요. 사용자가 제공한 `hmd`, `screenid`, `winRect` 등을 갖고 `PsychImaging('OpenWindow')`의 일부로 호출돼요.
