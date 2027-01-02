# PsychOpenHMDVRCore('GetStaticRenderParameters') — 양안 투영 행렬 및 IPD 조회

현재 OpenHMD 장치 설정에 맞는 왼쪽·오른쪽 눈의 `4x4` OpenGL 투영 행렬과 추정 동공간 거리(IPD)를 반환합니다.

## 자주 쓰는 예시

```matlab
[projL, projR, ipd] = PsychOpenHMDVRCore('GetStaticRenderParameters', openhmdPtr, 0.01, 10000.0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openhmdPtr` | OpenHMD 장치 핸들 | 필수 |
| `clipNear` | OpenGL 근거리 클리핑 평면 거리 | `0.01` |
| `clipFar` | OpenGL 원거리 클리핑 평면 거리 | `10000.0` |
| `projL`, `projR`, `ipd` *(반환)* | 좌·우안 `4x4` OpenGL 투영 행렬 / 추정 동공간 거리(IPD) | — |

## 주의할 점

- 일반적인 대칭 시야각 렌더링 설정에서는 `projL`과 `projR`이 동일하게 반환됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVRCore-GetStaticRenderParameters](https://psychtoolbox.org/docs/PsychOpenHMDVRCore-GetStaticRenderParameters) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVRCore](PsychOpenHMDVRCore.md), [PsychOpenHMDVRCore('GetUndistortionParameters')](PsychOpenHMDVRCore-GetUndistortionParameters.md)</sub>
