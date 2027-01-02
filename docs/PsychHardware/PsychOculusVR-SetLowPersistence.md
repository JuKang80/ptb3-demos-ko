# PsychOculusVR('SetLowPersistence') — OLED 저잔상(Low Persistence) 모드 설정

`'LowPersistence'` 모드의 이전 설정을 반환하고, Rift DK2 OLED 패널의 저잔상 모드를 켜거나 끕니다.

## 자주 쓰는 예시

```matlab
oldSetting = PsychOculusVR('SetLowPersistence', hmd, 1);   % 저잔상 모드 켜기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `enable` | `1`=저잔상 모드 켜기, `0`=끄기 | 현재 설정만 조회 |
| `oldSetting` *(반환)* | 변경 전 `'LowPersistence'` 설정값 | — |

## 주의할 점

- Rift DK2 OLED 패널에서 픽셀 점등 시간을 주사 주기의 일부로 줄여 모션 블러를 완화하며, Rift DK1에서는 효과가 없습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR('AutoSetupHMD')](PsychOculusVR-AutoSetupHMD.md), [PsychOculusVRCore('SetLowPersistence')](PsychOculusVRCore-SetLowPersistence.md)</sub>
