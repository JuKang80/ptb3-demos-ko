# PsychOculusVR('GetPanelFitterParameters') — 패널 피터 필요 여부 조회

지정한 Oculus HMD의 온스크린 창 구성에 사용자 지정 패널 피터(panel fitter) 태스크가 필요한지 여부를 반환합니다.

## 자주 쓰는 예시

```matlab
needPanelFitter = PsychOculusVR('GetPanelFitterParameters', hmd);
if needPanelFitter
    [bufferSize, imagingFlags, stereoMode] = PsychOculusVR('GetClientRenderingParameters', hmd);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `needPanelFitter` *(반환)* | 패널 피터 필요 여부 (`1`=필요, `0`=불필요) | — |

## 주의할 점

- 반환값이 `1`이면 `GetClientRenderingParameters`의 `bufferSize`가 온스크린 창의 `clientRect` 크기를 결정합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR('GetClientRenderingParameters')](PsychOculusVR-GetClientRenderingParameters.md), [PsychOculusVR('OpenWindowSetup')](PsychOculusVR-OpenWindowSetup.md)</sub>
