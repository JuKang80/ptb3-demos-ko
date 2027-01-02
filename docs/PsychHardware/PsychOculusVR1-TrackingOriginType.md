# PsychOculusVR1('TrackingOriginType') — 트래킹 원점 높이 기준 조회·설정

Oculus HMD 트래킹 좌표계의 원점을 눈 높이(HMD 기준) 또는 바닥 높이 기준으로 조회하거나 변경합니다.

## 자주 쓰는 예시

```matlab
oldType = PsychOculusVR1('TrackingOriginType', hmd, 1);   % 바닥 높이 기준으로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `newType` | 새 원점 유형 (`0`=눈 높이·HMD 높이, `1`=바닥 높이) | 현재 유형만 조회 |
| `oldType` *(반환)* | 변경 전 트래킹 원점 유형 (`0` 또는 `1`) | — |

## 주의할 점

- 눈 높이와 바닥 높이의 실제 기준은 `RecenterTrackingOrigin` 호출 및 Oculus GUI 센서 보정 결과에 따라 결정됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('RecenterTrackingOrigin')](PsychOculusVR1-RecenterTrackingOrigin.md), [PsychOculusVR1('PrepareRender')](PsychOculusVR1-PrepareRender.md)</sub>
