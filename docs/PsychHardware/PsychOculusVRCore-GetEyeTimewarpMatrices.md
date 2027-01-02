# PsychOculusVRCore('GetEyeTimewarpMatrices') — 타임워프 회전 행렬 조회

> 📘 원문 번역본: [PsychOculusVRCore('GetEyeTimewarpMatrices') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-GetEyeTimewarpMatrices.md)

지정한 눈의 타임워프(TimeWarp) 왜곡 보정에 사용할 시작·종료 시점 `4x4` 회전 행렬을 반환합니다.

## 자주 쓰는 예시

```matlab
[eyeRotStart, eyeRotEnd] = PsychOculusVRCore('GetEyeTimewarpMatrices', oculusPtr, 0, 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oculusPtr` | Oculus 장치 핸들 | 필수 |
| `eye` | 눈 인덱스 (`0`=왼쪽 눈, `1`=오른쪽 눈) | 필수 |
| `waitForTimewarpPoint` | `1`=다음 타임워프 시점까지 호출 스레드 대기, `0`=즉시 반환 | `0` |
| `eyeRotStartMatrix`, `eyeRotEndMatrix` *(반환)* | 해당 눈의 타임워프 시작·종료 `4x4` 회전 행렬 | — |

## 주의할 점

- `waitForTimewarpPoint=1`로 설정하면 타임워프 기준 시점에 도달할 때까지 호출 스레드가 블로킹됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-GetEyeTimewarpMatrices](https://psychtoolbox.org/docs/PsychOculusVRCore-GetEyeTimewarpMatrices) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVR('SetTimeWarp')](PsychOculusVR-SetTimeWarp.md)</sub>
