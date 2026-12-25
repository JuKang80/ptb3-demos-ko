# PsychOpenXRCore('TimingSupport') — 정밀 타이밍·타임스탬핑 지원 수준 반환

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-TimingSupport
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`timingSupport = PsychOpenXRCore('TimingSupport' [, openxrPtr]);`

OpenXR 장치 `openxrPtr`에서 이용 가능한 정밀 타이밍과 타임스탬핑 지원 수준을 반환해요. `openxrPtr`을 생략하면 OpenXR 런타임 역량에 대한 더 기본적이고 일반적인 평가를 반환해요.

확장되지 않은 표준 OpenXR-1 런타임은 2026년 10월 기준으로 신뢰할 수 있는 시각 자극 시작 시점 타임스탬핑을 지원하지 않고, 테스트된 대부분의 런타임은 신뢰할 수 있는 시작 시점 타이밍도 지원하지 않아요. 이런 런타임은 0을 반환해, 견딜 만한 정밀도를 위해 멀티스레딩 요령이 필요함을 알려줘요.

오픈소스 Monado 런타임은 정밀한 시작 시점 타이밍을 지원하고, 특수하게 맞춤화된 Linux+Monado 버전이나 미래의 Monado 버전에서는 더 나은 시작 시점 타임스탬핑을 지원할 수도 있어요. 이는 아래에 설명한 0이 아닌 플래그 하나 이상의 조합으로 보고돼요.

반환되는 `timingSupport`는 다음 플래그 중 하나의 논리합(OR)일 수 있어요.

- 0 = 없음. 멀티스레딩을 써야만 기본 타이밍과 타임스탬핑이 가능하지만, 그래도 신뢰도는 제한적이에요.
- 1 = 더 신뢰할 수 있고 정확한 타이밍·타임스탬핑 정밀도를 이용할 수 있지만, 성능이 크게 떨어지는 등의 단점이 있을 가능성이 커요.

같이 보기: PresentFrame, PresenterThreadEnable
