# PsychOpenXRCore('ViewType') — 뷰 종류 지정

OpenXR 장치의 렌더링 출력 레이어를 2D 쿼드 레이어와 3D 원근 프로젝션 레이어 중 하나로 조회하거나 전환합니다.

## 자주 쓰는 예시

```matlab
oldType = PsychOpenXRCore('ViewType', openxrPtr);
PsychOpenXRCore('ViewType', openxrPtr, 1);   % 3D 원근 프로젝션 레이어 사용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |
| `viewLayerType` | `0`=OpenXR 쿼드 레이어(2D 단안·입체 뷰), `1`=OpenXR 프로젝션 레이어(3D 원근 투영 뷰) | 현재 설정 조회만 수행 |
| `oldType` *(반환)* | 변경 전 뷰 종류(`0` 또는 `1`) | — |

## 주의할 점

- `0`(쿼드 레이어)은 천천히 갱신되거나 적극 추적하지 않는 자극을 안정적으로 표시하지만, 양안·입체 배치는 스크립트가 `View2DParameters` 등으로 직접 관리해야 합니다.
- `1`(프로젝션 레이어)은 3D 원근 렌더링을 자동 구성하지만, 일부 OpenXR 런타임에서는 `GetTrackingState`(`PsychVRHMD('PrepareRender')`) 기반의 활성 추적·렌더링 루프가 없으면 화면 떨림(judder)과 끊김이 생깁니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-ViewType](https://psychtoolbox.org/docs/PsychOpenXRCore-ViewType) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('View2DParameters')](PsychOpenXRCore-View2DParameters.md), [PsychOpenXRCore('Start')](PsychOpenXRCore-Start.md), [PsychOpenXRCore('Stop')](PsychOpenXRCore-Stop.md), [PsychOpenXRCore('GetTrackingState')](PsychOpenXRCore-GetTrackingState.md), [PsychOpenXRCore('NeedLocateForProjectionLayers')](PsychOpenXRCore-NeedLocateForProjectionLayers.md)</sub>
