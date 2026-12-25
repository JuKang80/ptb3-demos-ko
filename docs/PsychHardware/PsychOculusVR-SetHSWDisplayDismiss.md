# PsychOculusVR('SetHSWDisplayDismiss') — 건강·안전 경고 해제 방식 설정

- 원문: https://psychtoolbox.org/docs/PsychOculusVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`PsychOculusVR('SetHSWDisplayDismiss', hmd [, dismissTypes=1+2+4]);`

사용자가 "건강 및 안전 경고 표시(Health and safety warning display)"를 어떻게 해제할 수 있는지 설정해요. `dismissTypes`가 -1이면 경고를 비활성화하고, 0 이상이면 타임아웃이 되거나 사용자가 해제할 때까지 경고를 보여줘요.

해제 방식을 정하는 플래그는 더해서 조합할 수 있어요.

- +0 = 타임아웃이 있으면 그때까지 표시해요. 타임아웃이 없으면 영원히 기다려요.
- +1 = 키보드 키 입력으로 해제해요.
- +2 = 마우스 클릭이나 마우스패드 탭으로 해제해요.
- +4 = HMD를 두드리는 탭으로 해제해요(가속도계로 감지).
