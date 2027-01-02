# PsychVRHMD('GetStaticRenderParameters') — 양안 OpenGL 투영 행렬·시야각 조회

3D 장면 렌더링용 가상 카메라의 좌·우안 4×4 OpenGL 투영 행렬(`projL`, `projR`)과 라디안 단위 시야각(`fovL`, `fovR`)을 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
[projL, projR, fovL, fovR] = PsychVRHMD('GetStaticRenderParameters', hmd, 0.01, 1000.0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `clipNear` | OpenGL 근거리 클리핑 평면 거리 | `0.01` |
| `clipFar` | OpenGL 원거리 클리핑 평면 거리 | `10000.0` |

## 주의할 점

- 반환되는 `fovL`, `fovR`는 `[leftAngle, rightAngle, upAngle, downAngle]` 형식의 라디안(radian) 값이며, 일반 렌더링 시나리오에서는 `projL`과 `projR`이 보통 동일합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('PrepareRender')](PsychVRHMD-PrepareRender.md), [PsychVRHMD('SetupRenderingParameters')](PsychVRHMD-SetupRenderingParameters.md)</sub>
