# PsychOculusVR1('GetPerformanceStats') — 렌더링 성능 통계 조회

지정한 Oculus HMD 세션의 전역 및 프레임별 GPU·컴포지터 성능 통계를 반환합니다.

## 자주 쓰는 예시

```matlab
[gpuScale, frameStats, anyDropped, aswAvailable] = PsychOculusVR1('GetPerformanceStats', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `adaptiveGpuPerformanceScale`, `frameStats`, `anyFrameStatsDropped`, `aswIsAvailable` *(반환)* | 적응형 GPU 성능 스케일 / 프레임별 성능 통계 / 통계 누락 여부 / ASW(Asynchronous SpaceWarp) 가용 여부 | — |

## 주의할 점

- 성능 HUD와 함께 실시간 프레임 드롭이나 ASW 동작 여부를 점검할 때 `SetHUDState`와 병행해 활용할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('SetHUDState')](PsychOculusVR1-SetHUDState.md), [PsychOculusVR1('GetInfo')](PsychOculusVR1-GetInfo.md)</sub>
