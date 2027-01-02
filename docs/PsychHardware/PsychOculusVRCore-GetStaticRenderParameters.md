# PsychOculusVRCore('GetStaticRenderParameters') — 양안 OpenGL 투영 행렬 조회

> 📘 원문 번역본: [PsychOculusVRCore('GetStaticRenderParameters') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-GetStaticRenderParameters.md)

현재 Oculus 장치 설정에 맞는 왼쪽·오른쪽 눈의 `4x4` OpenGL 투영(projection) 행렬을 반환합니다.

## 자주 쓰는 예시

```matlab
[projL, projR] = PsychOculusVRCore('GetStaticRenderParameters', oculusPtr, 0.01, 10000.0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oculusPtr` | Oculus 장치 핸들 | 필수 |
| `clipNear` | OpenGL 근거리 클리핑 평면 거리 | `0.01` |
| `clipFar` | OpenGL 원거리 클리핑 평면 거리 | `10000.0` |
| `projL`, `projR` *(반환)* | 왼쪽·오른쪽 눈 렌더링용 `4x4` OpenGL 투영 행렬 | — |

## 주의할 점

- 일반적인 대칭 시야각 설정에서는 `projL`과 `projR`이 동일하게 반환됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-GetStaticRenderParameters](https://psychtoolbox.org/docs/PsychOculusVRCore-GetStaticRenderParameters) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVRCore('GetUndistortionParameters')](PsychOculusVRCore-GetUndistortionParameters.md)</sub>
