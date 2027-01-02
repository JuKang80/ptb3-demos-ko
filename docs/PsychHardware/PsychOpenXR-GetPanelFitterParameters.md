# PsychOpenXR('GetPanelFitterParameters') — 패널 피터 필요 여부 조회

지정한 OpenXR 장치의 온스크린 창 구성에 사용자 지정 패널 피터(panel fitter) 태스크가 필요한지 여부를 반환합니다.

## 자주 쓰는 예시

```matlab
needPanelFitter = PsychOpenXR('GetPanelFitterParameters', hmd);
if needPanelFitter
    [bufferSize, imagingFlags, stereoMode] = PsychOpenXR('GetClientRenderingParameters', hmd);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenXR 장치 핸들 | 필수 |
| `needPanelFitter` *(반환)* | 패널 피터 필요 여부 (`1`=필요, `0`=불필요) | — |

## 주의할 점

- 반환값이 `1`이면 `GetClientRenderingParameters`의 `bufferSize`를 온스크린 창의 `clientRect` 크기로 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychOpenXR('GetClientRenderingParameters')](PsychOpenXR-GetClientRenderingParameters.md), [PsychOpenXR('OpenWindowSetup')](PsychOpenXR-OpenWindowSetup.md)</sub>
