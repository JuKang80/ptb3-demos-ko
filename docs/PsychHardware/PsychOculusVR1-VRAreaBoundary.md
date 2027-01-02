# PsychOculusVR1('VRAreaBoundary') — VR 플레이 영역 경계 조회·표시 요청

Oculus HMD의 가디언(Guardian) 플레이 영역 및 바깥 영역 경계 표시를 요청하고, 바닥 투영 경계 좌표 행렬을 반환합니다.

## 자주 쓰는 예시

```matlab
[isVisible, playAreaBounds, outerAreaBounds] = PsychOculusVR1('VRAreaBoundary', hmd, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `requestVisible` | 경계 마커 표시 요청 (`1`=표시 요청, `0`=자체 표시 요청 취소) | 현재 상태만 조회 |
| `isVisible` *(반환)* | 현재 VR 영역 경계 표시 여부 (`1`/`0`) | — |
| `playAreaBounds`, `OuterAreaBounds` *(반환)* | 플레이 영역·바깥 영역 경계 `3xN` 행렬(각 열이 시계 방향 3D 정점 `[x;y;z]`, 미정의 시 `[]`) | — |

## 주의할 점

- 외부 시스템 설정이나 사용자가 경계에 근접해 경계가 표시되는 경우 `requestVisible=0`으로 강제 숨김은 불가능하며, 이 앱이 요청한 표시만 취소됩니다.
- 반환 행렬이 빈 행렬(`[]`)이면 가디언 경계가 아직 설정되지 않은 상태입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('TestVRBoundary')](PsychOculusVR1-TestVRBoundary.md), [PsychOculusVR1('TestVRBoundaryPoint')](PsychOculusVR1-TestVRBoundaryPoint.md)</sub>
