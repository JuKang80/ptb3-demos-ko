# PsychOpenHMDVRCore('HapticPulse') — 컨트롤러 햅틱 펄스 실행

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVRCore-HapticPulse
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`pulseEndTime = PsychOpenHMDVRCore('HapticPulse', openhmdPtr, controllerType [, duration=2.5][, freq=1.0][, amplitude=1.0]);`

OpenHMD 장치 `openhmdPtr`에 연결된 컨트롤러 `controllerType`에서 햅틱 피드백 펄스를 실행해요.

`duration`은 펄스의 지속 시간(초)이에요. 생략하면 함수는 즉시 반환하고 기본 지속 시간 2.5초가 쓰여요. 단, `freq` = 0으로 함수를 다시 호출하면 현재 활성화된 펄스를 취소할 수 있어요. 그 밖의 경우, 2.5초가 아닌 `duration`을 지정하면 햅틱 펄스가 지정된 지속 시간 동안 실행되고, 일부 컨트롤러 종류에서는 그 시간 동안 스크립트 실행이 막힐 수 있으며, 펄스가 끝날 것으로 예상되는 절대 시각을 반환해요.

`freq`는 정규화된 0.0–1.0 범위의 진동 주파수예요. 0 = 진행 중인 펄스를 즉시 끄기예요.

`amplitude`는 0.0–1.0 범위의 정규화된 진폭이에요.

반환 인자 `pulseEndTime`에는 함수를 호출한 시점에 추정한, 펄스가 끝날 것으로 예상되는 절대 시각(초)이 들어 있어요.

펄스 타이밍의 정밀도와 정확도는 알려지지 않았어요.
