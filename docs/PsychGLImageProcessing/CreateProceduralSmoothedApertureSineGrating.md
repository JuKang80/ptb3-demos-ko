# CreateProceduralSmoothedApertureSineGrating — 부드러운 원형 경계 사인파 격자 생성

> 📘 원문 번역본: [CreateProceduralSmoothedApertureSineGrating — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/CreateProceduralSmoothedApertureSineGrating.md)

가장자리가 부드럽게 감쇠하는 원형 개구부(smoothed aperture)를 가진 사인파 격자 프로시저럴 텍스처를 GPU에서 생성합니다.

## 자주 쓰는 예시

```matlab
[gratingid, gratingrect] = CreateProceduralSmoothedApertureSineGrating( ...
    win, 400, 400, [0.5 0.5 0.5 0], 180, 0.5, 25, 0, 0);
Screen('DrawTexture', win, gratingid, [], dstRect, angle, [], [], ...
    modulateColor, [], [], [phase+180, freq, contrast, 0]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 온스크린 창 핸들 | 생략 불가 |
| `width`, `height` | 격자의 최대 수학적 지지 영역 크기 (픽셀) | 생략 불가 |
| `backgroundColorOffset` | 최종 RGBA 색상에 더할 오프셋 색상 | `[0 0 0 0]` |
| `radius` | 원형 개구부 반지름 (픽셀) | `inf` (개구부 없음) |
| `contrastPreMultiplicator` | 요청한 `contrast` 값에 미리 곱할 스케일 계수 (`0.5` 지정 시 통상적 대비와 일치) | `1` |
| `sigma` | `radius - sigma`에서 `radius` 구간에 적용할 경계 스무딩 폭 (픽셀) | `0` |
| `useAlpha` | 스무딩 적용 채널 (`0`: 색상 채널에 곱함, `1`: 알파 채널에만 적용) | `0` |
| `method` | 감쇠 함수 선택 (`0`: cosine, `1`: smoothstep, `2`: 역 smoothstep) | `0` |

반환값 `[gratingid, gratingrect]`는 `Screen('DrawTexture(s)')`에 전달할 텍스처 핸들과 지지 영역 사각형입니다.

## 주의할 점

- `useAlpha=0`일 때는 사인파 변조가 알파 채널에도 함께 적용되므로, 알파 블렌딩을 켠 경우 `modulateColor`의 알파(또는 `globalAlpha`)를 `0`으로 두고 `backgroundColorOffset` 알파로 고정값을 쓰거나 `Screen('BlendFunction')` 색상 쓰기 마스크로 알파 쓰기를 막아야 합니다.
- `useAlpha=1`을 쓰면 RGB에는 개구부 감쇠가 적용되지 않고 알파 채널에만 가중치가 들어가므로, 반드시 알파 블렌딩을 활성화해야 감쇠가 화면에 반영됩니다.
- 다수의 격자를 그릴 때는 [DrawTextures](../Screen/DrawTextures.md)를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/CreateProceduralSmoothedApertureSineGrating](https://psychtoolbox.org/docs/CreateProceduralSmoothedApertureSineGrating) · 확인: 2026-12-26 · 관련: [CreateProceduralSineGrating](CreateProceduralSineGrating.md), [CreateProceduralSmoothedDisc](CreateProceduralSmoothedDisc.md), [ProceduralSmoothedApertureSineGratingDemo](../PsychDemos/ProceduralSmoothedApertureSineGratingDemo.md)</sub>
