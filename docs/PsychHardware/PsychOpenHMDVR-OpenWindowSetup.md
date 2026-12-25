# PsychOpenHMDVR('OpenWindowSetup') — 창 열기 전 재정의 파라미터 계산

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`[winRect, ovrfbOverrideRect, ovrSpecialFlags, ovrMultiSample, screenid] = PsychOpenHMDVR('OpenWindowSetup', hmd, screenid, winRect, ovrfbOverrideRect, ovrSpecialFlags, ovrMultiSample);`

주어진 입력·출력 인자에 대해 특정 HMD에 필요한 특수 재정의(override) 파라미터를 계산하고, `Screen('OpenWindow')` 명령이 실행되기 직전에 필요한 다른 준비 단계를 밟아요. 사용자가 준 hmd, screenid, winRect 등과 함께 `PsychImaging('OpenWindow')`의 일부로 호출돼요.
