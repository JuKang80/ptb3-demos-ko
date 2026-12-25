# PsychOculusVR1('RecenterTrackingOrigin') — 트래킹 원점 다시 맞추기

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`success = PsychOculusVR1('RecenterTrackingOrigin', hmd);`

현재 위치와 방향을 바탕으로 `hmd`의 트래킹 원점을 다시 맞춰요. 다시 맞추기에 성공하면 `success` = 1, 실패하면 0을 반환해요. 실패 이유 중 하나는 HMD가 대략 수평이 아니라 위쪽이나 아래쪽을 향하고 있는 경우일 수 있으며, 이는 허용되지 않아요. 이 함수는 Oculus GUI나 다른 사용자 입력이 다시 맞추기를 요청할 때도 자동으로 실행돼요. 그러면 `PrepareRender` 호출 중에 다시 맞추기가 자동 실행돼요.
