# PsychOculusVR1('GetTrackersState') — 트래킹 카메라·센서 상태 조회

지정한 Oculus HMD에 연결된 모든 외부 트래킹 카메라(센서)의 상태 정보를 구조체 배열로 반환합니다.

## 자주 쓰는 예시

```matlab
trackers = PsychOculusVR1('GetTrackersState', hmd);
fprintf('연결된 트래킹 센서 수: %d\n', length(trackers));
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `trackers` *(반환)* | 연결된 모든 트래킹 카메라·센서 정보를 담은 구조체 배열 | — |

## 주의할 점

- 다중 Oculus 센서 환경에서 각 카메라의 연결·추적 상태를 진단할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('PrepareRender')](PsychOculusVR1-PrepareRender.md), [PsychOculusVR1('RecenterTrackingOrigin')](PsychOculusVR1-RecenterTrackingOrigin.md)</sub>
