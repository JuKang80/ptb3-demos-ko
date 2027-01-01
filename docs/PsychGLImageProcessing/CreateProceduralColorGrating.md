# CreateProceduralColorGrating — 두 색상 간 사인/사각파 컬러 격자 프로시저럴 텍스처 생성

> 📘 원문 번역본: [CreateProceduralColorGrating — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/CreateProceduralColorGrating.md)

두 색상(`color1`, `color2`) 사이를 오가는 사인파 또는 사각파 컬러 격자(grating)를 GPU에서 실시간으로 그리는 프로시저럴 텍스처를 생성합니다.

## 자주 쓰는 예시

```matlab
[id, rect, shader] = CreateProceduralColorGrating(win, 400, 400, [1 0 0 1], [0 1 0 1], 180);
% auxParameters로 baseColor·contrast·sigma 등을 전달해 그리기 (ProceduralColorGratingDemo 참고)
Screen('DrawTexture', win, id, [], [], angle, [], [], baseColor, [], [], auxParams);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 온스크린 창 핸들 | 생략 불가 |
| `width` | GLSL 셰이더의 가상 너비 (픽셀) | 생략 불가 |
| `height` | GLSL 셰이더의 가상 높이 (픽셀) | 생략 불가 |
| `color1` | 격자의 한쪽 정점 색상 | `[1 0 0]` |
| `color2` | 격자의 반대쪽 정점 색상 | `[0 1 0]` |
| `radius` | 경계가 날카로운 원형 마스크 반지름 (픽셀, `0`이면 미적용) | `0` |

반환값 `[id, rect, shader]`는 텍스처 핸들(`id`), 크기 사각형(`rect`), 생성 후 `glUniform`으로 `color1`·`color2`·`radius`를 변경할 수 있는 GLSL 셰이더 핸들(`shader`)입니다.

## 주의할 점

- `Screen('DrawTexture')` 또는 `DrawTextures` 호출 시 `baseColor`, `contrast`, `sigma`를 제어합니다. `contrast=0`이면 두 색이 모두 `baseColor`와 같고, `contrast=1`이면 정확히 `color1`과 `color2`로 혼합됩니다(GLSL `mix` 선형 보간).
- `sigma == -1`이면 사인파 격자를, `sigma >= 0`이면 가장자리에 GLSL `smoothstep` 스무딩을 적용한 사각파 격자를 생성합니다. 이동(drift)하는 사각파에 소량의 `sigma`를 주면 점프 아티팩트를 줄일 수 있습니다.
- 실제 호출 인자 순서는 [ProceduralColorGratingDemo](../PsychDemos/ProceduralColorGratingDemo.md)를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/CreateProceduralColorGrating](https://psychtoolbox.org/docs/CreateProceduralColorGrating) · 확인: 2026-12-26 · 관련: [CreateProceduralSineGrating](CreateProceduralSineGrating.md), [CreateProceduralSquareWaveGrating](CreateProceduralSquareWaveGrating.md), [ProceduralColorGratingDemo](../PsychDemos/ProceduralColorGratingDemo.md)</sub>
