# CreateProceduralSineGrating — GPU 실시간 사인파 격자 프로시저럴 텍스처 생성

> 📘 원문 번역본: [CreateProceduralSineGrating — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/CreateProceduralSineGrating.md)

사인파 격자(sine grating) 자극 패치를 GPU 셰이더에서 실시간으로 그리는 프로시저럴 텍스처를 생성합니다.

## 자주 쓰는 예시

```matlab
[gratingid, gratingrect] = CreateProceduralSineGrating(win, 400, 400, [0.5 0.5 0.5 0], 180, 0.5);
dstRect = OffsetRect(gratingrect, xc, yc);
Screen('DrawTexture', win, gratingid, [], dstRect, angle, [], [], ...
    modulateColor, [], [], [phase+180, freq, contrast, 0]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 온스크린 창 핸들 | 생략 불가 |
| `width`, `height` | 격자의 최대 수학적 지지 영역 크기 (픽셀) | 생략 불가 |
| `backgroundColorOffset` | 최종 RGBA 색상에 더할 오프셋 색상 | `[0 0 0 0]` |
| `radius` | 원형 개구부(aperture) 반지름 (픽셀) | `inf` (개구부 없음) |
| `contrastPreMultiplicator` | 요청한 `contrast` 값에 미리 곱할 스케일 계수 (`0.5` 지정 시 통상적 대비와 일치) | `1` |

반환값 `[gratingid, gratingrect]`는 `Screen('DrawTexture(s)')`에 넘길 텍스처 핸들과 지지 영역 사각형입니다.

## 주의할 점

- 0도 격자 수식은 `g(x,y) = modulateColor * contrast * contrastPreMultiplicator * sin(x*2*pi*freq + phase) + Offset`이며, `auxParameters`의 `phase`는 도(degree), `freq`는 cycles/pixel 단위입니다.
- 공간 왜곡을 방지하려면 `dstRect` 크기를 `gratingrect`와 같게 유지하고, 여러 격자를 한 번에 그릴 때는 [DrawTextures](../Screen/DrawTextures.md)를 사용합니다.
- 개구부 경계를 부드럽게 처리하려면 [CreateProceduralSmoothedApertureSineGrating](CreateProceduralSmoothedApertureSineGrating.md)를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/CreateProceduralSineGrating](https://psychtoolbox.org/docs/CreateProceduralSineGrating) · 확인: 2026-12-26 · 관련: [CreateProceduralSmoothedApertureSineGrating](CreateProceduralSmoothedApertureSineGrating.md), [CreateProceduralSquareWaveGrating](CreateProceduralSquareWaveGrating.md), [DrawTextures](../Screen/DrawTextures.md)</sub>
