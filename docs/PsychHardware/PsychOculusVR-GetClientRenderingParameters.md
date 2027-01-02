# PsychOculusVR('GetClientRenderingParameters') — 클라이언트 렌더링 파라미터 조회

`SetupRenderingParameters`로 계산해 둔 눈별 권장 렌더 버퍼 크기, Screen 이미징 플래그, 입체 모드를 반환합니다.

## 자주 쓰는 예시

```matlab
PsychOculusVR('SetupRenderingParameters', hmd, 'Tracked3DVR');
[bufferSize, imagingFlags, stereoMode] = PsychOculusVR('GetClientRenderingParameters', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `bufferSize` *(반환)* | 눈당 권장 클라이언트 렌더 버퍼 픽셀 크기 `[width, height]` | — |
| `imagingFlags` *(반환)* | `Screen` 이미징 파이프라인에 필요한 이미징 모드 플래그 | — |
| `stereoMode` *(반환)* | `Screen` 이미징 파이프라인에 필요한 입체(`stereoMode`) 값 | — |

## 주의할 점

- 호출 전에 `PsychOculusVR('SetupRenderingParameters', hmd, ...)`로 내부 렌더링 파라미터가 먼저 설정되어 있어야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR('SetupRenderingParameters')](PsychOculusVR-SetupRenderingParameters.md), [PsychOculusVR('GetPanelFitterParameters')](PsychOculusVR-GetPanelFitterParameters.md)</sub>
