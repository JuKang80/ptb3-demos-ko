# PsychOculusVRCore('SetLowPersistence') — OLED 저잔상(Low Persistence) 모드 설정

> 📘 원문 번역본: [PsychOculusVRCore('SetLowPersistence') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-SetLowPersistence.md)

지정한 Oculus 장치 디스플레이 패널의 저잔상(low persistence) 모드를 켜거나 끄고 이전 설정값을 반환합니다.

## 자주 쓰는 예시

```matlab
oldPersistence = PsychOculusVRCore('SetLowPersistence', oculusPtr, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oculusPtr` | Oculus 장치 핸들 | 필수 |
| `lowPersistence` | `1`=저잔상 모드 켜기, `0`=끄기 | 현재 설정만 조회 |
| `oldPersistence` *(반환)* | 변경 전 저잔상 설정값 | — |

## 주의할 점

- 저잔상 모드는 픽셀을 프레임 주기의 일부 동안만 점등해 추적 안구 운동 등에 의한 모션 블러를 줄이지만, 화면 밝기가 낮아지고 민감한 피험자에게 깜빡임이 감지될 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-SetLowPersistence](https://psychtoolbox.org/docs/PsychOculusVRCore-SetLowPersistence) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVR('SetLowPersistence')](PsychOculusVR-SetLowPersistence.md)</sub>
