# PsychVRHMD('VRAreaBoundary') — VR 플레이 영역 경계 시각화 및 좌표 조회

VR 플레이 영역 경계 마커 표시를 요청하고 현재 표시 상태(`isVisible`)와 바닥 투영 경계 좌표 행렬(`playAreaBounds`, `OuterAreaBounds`)을 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
[isVisible, playAreaBounds, outerAreaBounds] = PsychVRHMD('VRAreaBoundary', hmd, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `requestVisible` | `1`=경계 마커 표시 요청, `0`=표시 요청 안 함 | 현재 상태·좌표만 조회 |

## 주의할 점

- 경계 행렬은 `3×n` 크기이며 각 열이 시계 방향 순서의 `[x; y; z]` 꼭짓점 좌표입니다(플레이 영역 미정의 또는 미지원 시 빈 행렬 반환).
- 대부분 드라이버는 `requestVisible` 플래그를 무시하므로 지원 여부는 `PsychOculusVR1` 등 개별 드라이버 문서를 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md)</sub>
