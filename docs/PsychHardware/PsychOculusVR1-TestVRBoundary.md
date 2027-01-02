# PsychOculusVR1('TestVRBoundary') — 트래킹 장치와 VR 경계 충돌 검사

HMD·컨트롤러 등 지정한 트래킹 장치가 가디언(Guardian) VR 플레이 영역 또는 바깥 경계와 충돌·근접했는지 검사합니다.

## 자주 쓰는 예시

```matlab
global OVR;
[isTriggering, dist, closestPt, normal] = ...
    PsychOculusVR1('TestVRBoundary', hmd, OVR.TrackedDevice_Touch, 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `trackedDeviceType` | `OVR.TrackedDevice_HMD`, `_LTouch`, `_RTouch`, `_Touch`, `_Object0`~`_Object3`, `_All` 상수 비트마스크(합) | 필수 |
| `boundaryType` | 검사할 경계 종류 (`0`=플레이 영역, `1`=바깥 경계) | 필수 |
| `isTriggering`, `closestDistance`, `closestPointxyz`, `surfaceNormal` *(반환)* | 충돌 임박 여부(`1`/`0`) / 최단 거리 / 최근접점 `[x;y;z]` / 표면 법선 `[nx;ny;nz]` | — |

## 주의할 점

- 유효한 결과를 얻으려면 대상 트래킹 장치가 온라인 상태이고 Oculus Guardian 경계가 사전에 설정되어 있어야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('TestVRBoundaryPoint')](PsychOculusVR1-TestVRBoundaryPoint.md), [PsychOculusVR1('VRAreaBoundary')](PsychOculusVR1-VRAreaBoundary.md)</sub>
