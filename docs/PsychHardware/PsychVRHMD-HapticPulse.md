# PsychVRHMD('HapticPulse') — 컨트롤러 햅틱 피드백 펄스 실행

- 원문: https://psychtoolbox.org/docs/PsychVRHMD
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`pulseEndTime = PsychVRHMD('HapticPulse', hmd, controllerType [, duration=XX][, freq=1.0][, amplitude=1.0]);`

지정한 `hmd`에 연결된 `controllerType` 컨트롤러에 햅틱 피드백 펄스(컨트롤러 진동)를 실행해요. `duration`은 원하는 펄스 지속 시간(초)이에요. Oculus 장치에서는 기본적으로 최대 2.5초 펄스가 실행되지만, 다른 제조사 장치는 최대값이 다를 수 있어요. `freq`는 0.0~1.0 범위의 정규화 주파수이고, 0이면 진행 중인 펄스를 끄려 해요. 정규화 주파수가 특정 햅틱 장치에 어떻게 대응하는지는 장치와 런타임에 크게 좌우돼요. `amplitude`는 0.0~1.0 범위의 정규화 진동 진폭이에요.

`pulseEndTime`은 주어진 파라미터 기준 진동이 멈출 것으로 예상되는 시각(초)을 반환해요. 현재 이 함수는 기본 `duration`에서는 즉시 반환하고, 펄스는 장치가 지원하는 최대 지속 시간 뒤에 끝나요. 최대값보다 작은 `duration` 값은 일부 컨트롤러 종류에서 그 시간이 지날 때까지 함수 실행을 막아요.

이 함수의 동작은 VR 드라이버와 장치 종류에 크게 좌우되므로, Oculus 시스템이면 PsychOculusVR이나 PsychOculusVR1 도움말 같은 드라이버별 문서를 확인해야 해요. GetInfo가 info.hapticFeedbackSupported == 0을 반환하는 등 일부 드라이버에서는 아무 동작도 하지 않을 수 있어요.

[역주] 원문 호출 구문의 기본값 표기 `duration=XX`에서 XX의 실제 기본값은 미확인이에요.
