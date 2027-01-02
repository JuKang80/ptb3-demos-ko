# PsychVRHMD('GetClientRenderingParameters') — 클라이언트 렌더링 파라미터 조회

`SetupRenderingParameters`가 계산한 눈별 권장 클라이언트 렌더버퍼 크기(`bufferSize`), 이미징 파이프라인 플래그(`imagingFlags`), 스테레오 모드(`stereoMode`)를 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
[bufferSize, imagingFlags, stereoMode] = PsychVRHMD('GetClientRenderingParameters', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |

## 주의할 점

- 일반적으로 `PsychImaging()`이 온스크린 창을 구성할 때 내부적으로 자동 호출하므로 일반 실험 스크립트에서 직접 호출할 필요는 거의 없습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('SetupRenderingParameters')](PsychVRHMD-SetupRenderingParameters.md), [PsychVRHMD('GetPanelFitterParameters')](PsychVRHMD-GetPanelFitterParameters.md)</sub>
