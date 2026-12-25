# PsychOculusVR1('HapticPulse') — 컨트롤러 햅틱 펄스 실행

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`pulseEndTime = PsychOculusVR1('HapticPulse', hmd, controllerType [, duration=2.5][, freq=1.0][, amplitude=1.0]);`

지정한 `hmd`에 연결된 지정한 `controllerType`에 햅틱 피드백 펄스, 즉 컨트롤러 진동을 실행해요. `duration`은 초 단위 펄스 지속 시간이며, 기본값으로는 최대 2.5초가 실행돼요. `freq`는 0.0~1.0 범위의 정규화된 주파수예요. 값 0은 진행 중인 펄스를 비활성화해요. Oculus 런타임 버전 1.11 기준으로는 `freq` 값 0.5와 1.0만 재현돼요. 다른 `freq` 값은 그 값들로 클램핑/양자화돼요. `amplitude`는 정규화된 0.0~1.0 범위의 진동 진폭이에요.

참고로 원문은 2018년 11월, Oculus SDK 1.16, 런타임 1.32 기준으로 이것이 매우 불안정하게 동작하며, 적어도 테스트한 XBox 컨트롤러에서는 자주 전혀 동작하지 않는다고 해요.

`pulseEndTime`은 주어진 파라미터를 기준으로 예상되는 진동 종료 시각을 초 단위로 반환해요. 현재 이 함수는 (기본값) `duration` 2.5초에서는 즉시 반환하고 펄스는 2.5초 뒤에 끝나요. 더 작은 `duration` 값은 일부 컨트롤러 종류에서 `duration`이 지날 때까지 함수 실행을 막아요.
