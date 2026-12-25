# PsychOpenHMDVR('SetHSWDisplayDismiss') — 건강·안전 경고 해제 방식 설정

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`PsychOpenHMDVR('SetHSWDisplayDismiss', hmd [, dismissTypes=1+2+4]);`

사용자가 "건강·안전 경고 표시(Health and safety warning display)"를 어떻게 해제할 수 있는지 설정해요. `dismissTypes`가 -1이면 이 경고 표시(HSWD)를 비활성화하고, 0 이상이면 시간 제한이 끝날 때까지, 또는 사용자가 해제할 때까지 경고 표시를 보여 줘요.

해제 방식은 다음 플래그를 더해 정해요.

- +0 — 시간 제한이 있으면 그때까지 표시해요. 시간 제한이 없으면 영원히 기다려요.
- +1 — 키보드 키 입력으로 해제해요.
- +2 — 마우스 클릭이나 마우스패드 탭으로 해제해요.
- +4 — 연결된 VR 컨트롤러(예: 터치 컨트롤러)의 버튼을 눌러 해제해요.
