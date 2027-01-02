# PsychOculusVR1('PanelOverdriveParameters') — 패널 오버드라이브 파라미터 (하위 호환용)

OLED 패널 오버드라이브 파라미터를 조회·설정하는 인터페이스이지만, `PsychOculusVR1`에서는 사용 중단(deprecated)된 하위 호환용 무동작 명령입니다.

## 자주 쓰는 예시

```matlab
oldSettings = PsychOculusVR1('PanelOverdriveParameters', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `newparams` | `[upscale, downscale, gamma]` 3요소 벡터(하위 호환용, 무시됨) | 현재 설정만 조회 |
| `oldSettings` *(반환)* | 이전 설정값(호환용) | — |

## 주의할 점

- Rift DK2 전용 기능이었던 `PsychOculusVR` 및 `PsychVRHMD`와의 하위 호환을 위해서만 유지되며 실제로는 아무 동작도 하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('SetFastResponse')](PsychOculusVR1-SetFastResponse.md), [PsychOculusVR('PanelOverdriveParameters')](PsychOculusVR-PanelOverdriveParameters.md)</sub>
