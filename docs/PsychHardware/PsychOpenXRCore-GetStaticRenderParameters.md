# PsychOpenXRCore('GetStaticRenderParameters') — 정적 렌더링 파라미터 반환

현재 OpenXR 장치 설정에 맞는 양안 OpenGL 4×4 투영 행렬과 시야각(FOV)을 반환합니다.

## 자주 쓰는 예시

```matlab
[projL, projR, fovL, fovR] = PsychOpenXRCore('GetStaticRenderParameters', openxrPtr);
[projL, projR] = PsychOpenXRCore('GetStaticRenderParameters', openxrPtr, 0.05, 500.0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |
| `clipNear` | OpenGL 근거리 클리핑 평면 거리 | `0.01` |
| `clipFar` | OpenGL 원거리 클리핑 평면 거리 | `10000.0` |
| `projL`, `projR` *(반환)* | 왼쪽·오른쪽 눈 렌더링용 `4×4` OpenGL 투영 행렬 | — |
| `fovL`, `fovR` *(반환)* | 왼쪽·오른쪽 눈 시야각 `[leftAngle, rightAngle, upAngle, downAngle]`(광축 기준 라디안) | — |

## 주의할 점

- `fovL`과 `fovR`의 각도 단위는 도(degree)가 아니라 광축 기준 라디안(radian)이며, 일반적인 설정에서는 `projL`과 `projR`이 동일한 경우가 많습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-GetStaticRenderParameters](https://psychtoolbox.org/docs/PsychOpenXRCore-GetStaticRenderParameters) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('GetFovTextureSize')](PsychOpenXRCore-GetFovTextureSize.md), [PsychVRHMD('GetStaticRenderParameters')](PsychVRHMD-GetStaticRenderParameters.md)</sub>
