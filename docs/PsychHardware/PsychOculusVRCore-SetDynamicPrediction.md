# PsychOculusVRCore('SetDynamicPrediction') — 동적 헤드 예측 모드 설정

> 📘 원문 번역본: [PsychOculusVRCore('SetDynamicPrediction') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-SetDynamicPrediction.md)

지정한 Oculus 장치의 동적 예측(dynamic prediction) 모드를 켜거나 끄고 이전 설정값을 반환합니다.

## 자주 쓰는 예시

```matlab
oldPrediction = PsychOculusVRCore('SetDynamicPrediction', oculusPtr, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oculusPtr` | Oculus 장치 핸들 | 필수 |
| `dynamicPrediction` | `1`=동적 예측 켜기, `0`=끄기 | 현재 설정만 조회 |
| `oldDynamicPrediction` *(반환)* | 변경 전 동적 예측 설정값 | — |

## 주의할 점

- 동적 예측을 켜면 스캔아웃 시점에 맞춰 머리 자세 예측 구간을 자동으로 조정해 지각 지연을 줄입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-SetDynamicPrediction](https://psychtoolbox.org/docs/PsychOculusVRCore-SetDynamicPrediction) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVRCore('GetTrackingState')](PsychOculusVRCore-GetTrackingState.md)</sub>
