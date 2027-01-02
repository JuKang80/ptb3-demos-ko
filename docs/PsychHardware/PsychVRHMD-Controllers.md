# PsychVRHMD('Controllers') — 연결된 컨트롤러 비트마스크 조회

HMD에 연결된 모든 VR 컨트롤러 종류를 `OVR.ControllerType_XXX` 플래그 조합 비트마스크로 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
global OVR;
controllerMask = PsychVRHMD('Controllers', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |

## 주의할 점

- HMD를 연(`Open`) 시점에 감지된 컨트롤러만 반영하며, 실행 중 핫플러그로 새로 연결되거나 분리된 컨트롤러는 자동 감지하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('GetInputState')](PsychVRHMD-GetInputState.md), [PsychVRHMD('HapticPulse')](PsychVRHMD-HapticPulse.md)</sub>
