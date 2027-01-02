# PsychOpenXRCore('View2DParameters') — 2D 쿼드 뷰 매개변수 조회·지정

OpenXR 단안·입체 2D 쿼드 뷰(또는 `Stop`된 3D 모드의 2D 쿼드 뷰)에서 가상 뷰스크린의 위치, 크기, 방향을 조회하거나 설정합니다.

## 자주 쓰는 예시

```matlab
[oldPos, oldSize, oldOri] = PsychOpenXRCore('View2DParameters', openxrPtr, 0, [0, 0, -0.5], [0.8, 1.0], 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |
| `eye` | 대상 눈(`0`=왼쪽 눈 또는 단안 뷰, `1`=입체 모드의 오른쪽 눈) | 필수 |
| `position` | 참가자 눈 기준 가상 뷰스크린 중심의 3D 위치 `[x, y, z]`(미터; `[]`이면 변경 안 함) | 기존 위치 유지 |
| `size` | 가상 뷰스크린 겉보기 `[width, height]`(미터; `[]`이면 변경 안 함) | 기존 크기 유지 |
| `orientation` | 방향 쿼터니언 `[rx, ry, rz, rw]` 또는 시선 축(z축) 회전 각도 스칼라(도) | 기존 방향 유지 |
| `oldPosition`, `oldSize`, `oldOrientation` *(반환)* | 변경 전 위치, 크기, 방향(쿼터니언) 설정 | — |

## 주의할 점

- 세션 시작 시 기본 위치는 정면 응시선 위의 편안한 시청 거리이며, 기본 크기는 높이 `1`미터에 Psychtoolbox 온스크린 창의 종횡비를 유지하는 너비로 맞춰집니다.
- `position`과 `size`에 빈 행렬 `[]`을 넘기면 해당 항목은 바꾸지 않고 나머지 설정만 변경할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-View2DParameters](https://psychtoolbox.org/docs/PsychOpenXRCore-View2DParameters) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('ViewType')](PsychOpenXRCore-ViewType.md), [PsychVRHMD('View2DParameters')](PsychVRHMD-View2DParameters.md)</sub>
