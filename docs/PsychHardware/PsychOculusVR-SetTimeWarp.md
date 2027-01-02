# PsychOculusVR('SetTimeWarp') — 타임워프(TimeWarp) 모드 설정

`'TimeWarp'` 모드의 이전 설정을 반환하고, 실행 중에 2D 이미지 타임워핑을 켜거나 끕니다.

## 자주 쓰는 예시

```matlab
oldSetting = PsychOculusVR('SetTimeWarp', hmd, 1);   % TimeWarp 켜기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `enable` | `1`=TimeWarp 켜기, `0`=끄기 | 현재 설정만 조회 |
| `oldSetting` *(반환)* | 변경 전 `'TimeWarp'` 설정값 | — |

## 주의할 점

- 실행 중에 이 명령으로 전환하려면 세션 시작 시(`AutoSetupHMD` 또는 `SetupRenderingParameters`) `'TimeWarp'` 요구사항을 미리 활성화해 두어야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR('AutoSetupHMD')](PsychOculusVR-AutoSetupHMD.md), [PsychOculusVRCore('GetEyeTimewarpMatrices')](PsychOculusVRCore-GetEyeTimewarpMatrices.md)</sub>
