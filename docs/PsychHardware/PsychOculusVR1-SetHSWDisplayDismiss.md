# PsychOculusVR1('SetHSWDisplayDismiss') — 건강·안전 경고 표시 해제 방식 설정

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`PsychOculusVR1('SetHSWDisplayDismiss', hmd [, dismissTypes=1+2+4]);`

사용자가 "건강 및 안전 경고 표시(Health and safety warning display)"를 어떻게 해제할 수 있는지 설정해요. `dismissTypes` 각 값의 의미는 원문에 설명이 없어 미확인이에요.

사용 중단(deprecated)됐어요. 이 함수는 아무 동작도 하지 않아요. 옛 Oculus 드라이버와 `PsychVRHMD`와의 (하위) 호환성을 위해서만 존재해요. 현재 `OculusVR` 런타임 1.0은 VR 세션 시작마다 건강 및 안전 경고를 표시하도록 강제해요.
