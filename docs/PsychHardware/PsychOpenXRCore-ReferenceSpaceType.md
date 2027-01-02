# PsychOpenXRCore('ReferenceSpaceType') — 기준 공간(reference space) 종류 지정

OpenXR 추적 좌표계의 기준 공간 종류를 조회하거나 변경하고 보행 가능한 직사각형 영역 크기를 반환합니다.

## 자주 쓰는 예시

```matlab
[oldType, spaceSize] = PsychOpenXRCore('ReferenceSpaceType', openxrPtr, 2);   % LOCAL 공간
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |
| `newType` | OpenXR 기준 공간 종류(`1`=VIEW, `2`=LOCAL, `3`=STAGE, `1000038000`=UNBOUNDED_MSFT) | 현재 설정 조회만 수행 |
| `oldType` *(반환)* | 변경 전 현재 기준 공간 종류 코드 | — |
| `spaceSize` *(반환)* | 원점 중심의 안전한 직사각형 보행 영역 `[width, height]`(미터; 조회 불가 시 `[]`) | — |

## 주의할 점

- 모든 OpenXR 런타임에서 공통으로 지원하는 기준 공간은 `1`(눈높이·머리 고정 `VIEW`)과 `2`(로컬 추적 원점 `LOCAL`)뿐입니다.
- `2`(`LOCAL`)와 `3`(바닥 높이 직사각형 `STAGE`)의 원점은 OpenXR 런타임의 보정 GUI나 구성 파일로 미리 설정됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-ReferenceSpaceType](https://psychtoolbox.org/docs/PsychOpenXRCore-ReferenceSpaceType) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('GetTrackingState')](PsychOpenXRCore-GetTrackingState.md), [PsychOpenXRCore('GetInputState')](PsychOpenXRCore-GetInputState.md), [PsychOpenXR('VRAreaBoundary')](PsychOpenXR-VRAreaBoundary.md)</sub>
