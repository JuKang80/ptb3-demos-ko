# PsychVRHMD('GetPanelFitterParameters') — 패널 피터 필요 여부 조회

HMD 출력을 위해 맞춤형 패널 피터(panel fitter) 이미징 태스크가 필요한지 여부를 `1` 또는 `0`으로 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
needPanelFitter = PsychVRHMD('GetPanelFitterParameters', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |

## 주의할 점

- `needPanelFitter`가 `1`이면 `PsychVRHMD('GetClientRenderingParameters', hmd)`가 반환하는 `bufferSize`가 온스크린 창의 `clientRect` 크기를 정의합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('GetClientRenderingParameters')](PsychVRHMD-GetClientRenderingParameters.md)</sub>
