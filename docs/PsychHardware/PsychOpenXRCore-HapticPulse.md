# PsychOpenXRCore('HapticPulse') — 컨트롤러 햅틱 펄스 요청

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-HapticPulse
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`pulseEndTime = PsychOpenXRCore('HapticPulse', openxrPtr, controllerType [, duration=2.5][, freq][, amplitude=1.0]);`

OpenXR 장치 `openxrPtr`에 연결된 컨트롤러 `controllerType`에 햅틱 피드백 펄스 실행을 요청해요.

함수는 즉시 반환하지만, OpenXR 런타임에 따라 실제 효과는 나중에 나타날 수 있어요. 예를 들어 MS-Windows의 Oculus 런타임은 다음 Screen('Flip') 때에야 동작해요. 원문은 이를 아쉬운 점이라고 적어요.

`duration`은 펄스 지속 시간(초)이에요. 생략하면 기본값 2.5초를 써요. 지정하면 그 지속 시간을 요청해요. 지속 시간 0은 런타임과 하드웨어에 따른 최소 지속 시간으로 대응돼요. 예를 들어 0.1초가 흔한 최소값이에요. 런타임과 하드웨어에 따라 최대 지속 시간이 있어 런타임이 `duration`을 그 값으로 제한할 수도 있어요. 예를 들어 Microsoft Windows용 Oculus OpenXR 런타임의 Oculus 터치 컨트롤러는 2.5초보다 긴 햅틱 피드백 펄스를 실행하지 않아요.

`freq`는 요청하는 진동 주파수예요. `freq`가 1보다 크면 Hz 단위로, 그 외에는 정규화된 0.0~1.0 범위로 이해해요.

- 0 = 진행 중인 펄스를 즉시 끔
- 0 < freq <= 1은 다른 구형 XR API·런타임·Oculus 장치와의 호환을 위해 0 Hz~320 Hz로 대응돼요.
- freq > 1은 요청 주파수(Hz)로 그대로 전달돼요. OpenXR 런타임과 장치는 freq를 런타임·하드웨어에 따른 최소·최대 범위로 제한하거나, 실제 freq를 지원하는 몇 가지 이산 값으로 양자화할 수 있어요. 예를 들어 Oculus CV-1 터치 컨트롤러는 160 Hz와 320 Hz만 지원하고, Oculus S 터치 컨트롤러는 160 Hz와 500 Hz만 지원해요.

`freq`를 생략하면 XR_FREQUENCY_UNSPECIFIED를 골라, OpenXR 런타임이 재량으로 적당한 주파수를 고르게 해요.

`amplitude`는 진동 세기의 정규화된 진폭으로 범위는 0.0~1.0이에요.

반환 인자 `pulseEndTime`에는 함수 호출 시점에 추정한, 펄스가 끝날 것으로 예상되는 절대 시간(초)이 들어 있어요.

펄스 타이밍의 정밀도와 정확도는 런타임에 따라 달라질 수 있어요. 시스템에 따라 펄스가 지정보다 짧거나 길게 지속되거나, 지연을 두고 시작될 수 있어요.
