# PsychOpenXRCore('ViewType') — 뷰 종류 지정

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-ViewType
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`oldType = PsychOpenXRCore('ViewType', openxrPtr [, viewLayerType]);`

OpenXR 장치 `openxrPtr`의 뷰 종류를 지정해요. 현재 뷰 종류를 `oldType`으로 반환하고, 선택적으로 새 뷰 종류를 `viewLayerType`으로 지정할 수 있어요.

- 0 = OpenXR 쿼드 레이어(quad layer)를 통한 2D 단안 또는 입체 뷰를 써요. 적극적으로 추적하지 않거나 천천히 갱신되는 자극 표시에 OpenXR 적합 런타임에서 안정적으로 유지된다고 해요. 양안·입체 표시와 원근이 맞는 3D 렌더링을 위해 이 뷰들을 제대로 배치하는 건 스크립트의 책임이에요. 기본값이 아닌 값으로 설정하는 건 PsychOpenXRCore('View2DParameters')를 보세요.
- 1 = OpenXR 프로젝션 레이어(projection layer)를 통한 3D 원근 투영 뷰를 써요. 원근이 맞는 좋은 3D 렌더링을 위해 자동 구성되지만, 일부 OpenXR 런타임에서는 제대로 동작하려면 활성 추적 → 렌더링 → 표시 루프가 필요하고, 그렇지 않으면 표시에 떨림(judder)과 끊김(jerk)이 생겨요. PsychOpenXRCore('GetTrackingState')가 이를 수동으로 구동하며, 보통 PsychVRHMD('PrepareRender')를 거쳐 호출돼요.

[역주] 원문에 "Cfe."라고 적혀 있어요. "Cf."(참조)의 오타로 보여요. 또 "your scripts responsibility"에는 소유격 아포스트로피가 빠져 있어요.

같이 보기: View2DParameters, Start, Stop, GetTrackingState, NeedLocateForProjectionLayers
