# PsychOpenXR('VRAreaBoundary') — VR 플레이 영역 경계 조회

OpenXR HMD 장치의 VR 플레이 영역 경계 좌표를 조회하고 경계 시각화 표시를 요청합니다.

## 자주 쓰는 예시

```matlab
[isVisible, playAreaBounds, OuterAreaBounds] = PsychOpenXR('VRAreaBoundary', hmd);
[isVisible, playAreaBounds] = PsychOpenXR('VRAreaBoundary', hmd, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | `PsychOpenXR('Open')`으로 얻은 HMD 장치 핸들 | 필수 |
| `requestVisible` | 경계 영역 마커 표시 요청(`1`=표시 요청, `0`=요청 안 함; OpenXR에서는 무시됨) | `0` |
| `isVisible` *(반환)* | 경계 현재 표시 상태(이 드라이버는 항상 `0` 반환) | — |
| `playAreaBounds` *(반환)* | 바닥에 투영된 플레이 영역 경계의 `3×n` 행렬(각 열 `[x; y; z]`, 시계 방향; 미정의 시 빈 행렬 `[]`) | — |
| `OuterAreaBounds` *(반환)* | 바깥 영역 경계의 `3×n` 행렬(현재 `playAreaBounds`와 동일한 값 반환) | — |

## 주의할 점

- `requestVisible` 인자는 호환을 위해 받지만 OpenXR 런타임에서는 무시되며 `isVisible`은 항상 `0`을 반환합니다.
- 비확장 표준 OpenXR 런타임은 복잡한 다각형 경계 대신 경계 직사각형 좌표만 반환하며, 플레이 영역이 설정되지 않았으면 빈 값(`[]`)을 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychVRHMD('VRAreaBoundary')](PsychVRHMD-VRAreaBoundary.md), [PsychOpenXRCore('ReferenceSpaceType')](PsychOpenXRCore-ReferenceSpaceType.md)</sub>
