# PsychOpenHMDVR('Controllers') — 연결된 컨트롤러 비트마스크 조회

지정한 OpenHMD 장치에 연결된 컨트롤러 종류를 `OVR.ControllerType_XXX` 플래그 조합 비트마스크로 반환합니다.

## 자주 쓰는 예시

```matlab
controllers = PsychOpenHMDVR('Controllers', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenHMD 핸들 | 필수 |
| `controllers` *(반환)* | 연결된 컨트롤러의 `OVR.ControllerType_XXX` 비트마스크 | — |

## 주의할 점

- HMD를 연 이후 컨트롤러를 핫플러그로 연결하거나 분리한 변화는 감지하지 못하며, `Open` 시점의 상태만 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVR('GetInputState')](PsychOpenHMDVR-GetInputState.md), [PsychOpenHMDVR('HapticPulse')](PsychOpenHMDVR-HapticPulse.md)</sub>
