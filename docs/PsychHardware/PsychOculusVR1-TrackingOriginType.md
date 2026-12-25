# PsychOculusVR1('TrackingOriginType') — 트래킹 원점 유형

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`oldType = PsychOculusVR1('TrackingOriginType', hmd [, newType]);`

Oculus 장치 `oculusPtr`의 트래킹 원점 유형을 지정해요. 현재 트래킹 원점 유형을 `oldType`으로 반환해요.

> [역주] 호출 구문은 인자를 `hmd`로 적지만 설명은 `oculusPtr`로 적어 표기가 달라요. 실제 인자 이름은 미확인이에요.

선택적으로 새 트래킹 원점 유형을 `newType`으로 지정할 수 있어요. 유형은 다음 중 하나여야 해요.

- 0 = 원점이 눈 높이(HMD 높이)에 있어요.
- 1 = 원점이 바닥 높이에 있어요.

눈 높이와 바닥 높이는 `RecenterTrackingOrigin` 호출과 Oculus GUI 애플리케이션의 센서 보정 과정에서 시스템이 정의해요.
