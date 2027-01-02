# PsychOculusVR('PanelOverdriveParameters') — OLED 패널 오버드라이브 파라미터 설정·조회

`'FastResponse'` 모드 활성화 시 Rift DK2 OLED 패널의 픽셀 응답 부스트(오버드라이브) 파라미터를 조회하거나 변경합니다.

## 자주 쓰는 예시

```matlab
oldSettings = PsychOculusVR('PanelOverdriveParameters', hmd);
PsychOculusVR('PanelOverdriveParameters', hmd, [0.10, 0.05, 1]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `newparams` | `[upscale, downscale, gamma]` 3요소 벡터 (`upscale`=상승 부스트 기본 `0.10`, `downscale`=하강 보정 기본 `0.05`, `gamma`=감마 2.2 보정 패스 사용 여부 기본 `1`) | 현재 설정만 조회 |
| `oldSettings` *(반환)* | 변경 전 `[upscale, downscale, gamma]` 설정 벡터 | — |

## 주의할 점

- Rift DK2 OLED 패널은 밝기가 낮아질 때보다 올라갈 때 전환이 더 느리므로 기본 설정에서 `upscale`(10%)이 `downscale`(5%)보다 크게 지정됩니다.
- 세션 시작 시 `'FastResponse'` 모드가 활성화되어 있어야 패널 오버드라이브가 동작합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR('SetFastResponse')](PsychOculusVR-SetFastResponse.md), [PsychOculusVR('AutoSetupHMD')](PsychOculusVR-AutoSetupHMD.md)</sub>
