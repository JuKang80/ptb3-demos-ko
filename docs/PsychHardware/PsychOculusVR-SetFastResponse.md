# PsychOculusVR('SetFastResponse') — OLED 빠른 응답(오버드라이브) 모드 설정

`'FastResponse'` 모드의 이전 설정을 반환하고, 실행 중에 OLED 패널 오버드라이브 모드를 켜거나 끕니다.

## 자주 쓰는 예시

```matlab
oldSetting = PsychOculusVR('SetFastResponse', hmd, 1);   % 알고리즘 기반 오버드라이브 켜기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `enable` | `0`=끄기, `1`=알고리즘 기반 오버드라이브, `2` 또는 `3`=서로 다른 LUT 기반 오버드라이브 모드 | 현재 설정만 조회 |
| `oldSetting` *(반환)* | 변경 전 `'FastResponse'` 설정값 | — |

## 주의할 점

- 실행 중에 이 명령으로 전환하려면 세션 시작 시(`AutoSetupHMD` 또는 `SetupRenderingParameters`) `'FastResponse'` 요구사항을 미리 활성화해 두어야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR('PanelOverdriveParameters')](PsychOculusVR-PanelOverdriveParameters.md), [PsychOculusVR('AutoSetupHMD')](PsychOculusVR-AutoSetupHMD.md)</sub>
