# PsychOpenXRCore('PresenterThreadEnable') — 비동기 백그라운드 프레젠터 스레드 켜기·끄기

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-PresenterThreadEnable
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`oldEnable = PsychOpenXRCore('PresenterThreadEnable', openxrPtr [, enableThread]);`

OpenXR 장치 `openxrPtr`의 비동기 백그라운드 프레젠터 스레드를 켜거나 꺼요.

이 스레드는 일부 OpenXR 런타임의 일부 상황에서, 사용자 스크립트가 활성 추적 → 렌더링 → 표시 루프를 돌리지 않거나 너무 느리게·일시 정지와 함께 돌릴 때 안정적인 시각 자극을 제공하기 위해 필요해요. 시간 지정 자극 표시나 어느 정도 합리적인 자극 시작 시점 타임스탬핑에도 필요할 수 있어요. 이는 모두 사용 중인 OpenXR 런타임에 크게 달려 있어요. 가능하면 더 나은 성능을 위해 스레드를 피해야 해요.

현재 설정을 `oldEnable`로 반환하고, 선택적으로 새 설정을 `enableThread`로 지정할 수 있어요.

- 0 = 스레드를 끄고, 모든 작업을 사용자 스크립트가 구동하는 동기 방식으로 해요.
- 1 = 사용자 스크립트와 독립적으로 시각 갱신 루프를 구동하는 스레드를 켜요.

같이 보기: Start, Stop, GetTrackingState, NeedLocateForProjectionLayers
