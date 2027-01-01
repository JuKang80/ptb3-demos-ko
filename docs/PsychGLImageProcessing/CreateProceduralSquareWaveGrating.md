# CreateProceduralSquareWaveGrating — GPU 실시간 사각파 격자 프로시저럴 텍스처 생성

> 📘 원문 번역본: [CreateProceduralSquareWaveGrating — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/CreateProceduralSquareWaveGrating.md)

사각파 격자(square-wave grating) 자극 패치를 GPU 셰이더에서 실시간으로 그리는 프로시저럴 텍스처를 생성합니다.

## 자주 쓰는 예시

```matlab
[gratingid, gratingrect] = CreateProceduralSquareWaveGrating(win, 400, 400, [0.5 0.5 0.5 0], 180, 0.5);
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

반환값 `[gratingid, gratingrect]`는 `Screen('DrawTexture(s)')`에 전달할 텍스처 핸들과 지지 영역 사각형입니다.

## 주의할 점

- `width`×`height`가 너무 작으면 격자 외곽이 잘리고, 지나치게 크면 그리기 성능이 저하됩니다.
- `contrastPreMultiplicator = 0.5`로 설정하면 그리기 시 전달하는 `contrast` 값이 통상적인 격자 대비 개념과 일치합니다.
- 실제 파라미터 전달과 응용 예제는 [ProceduralSquareWaveDemo](../PsychDemos/ProceduralSquareWaveDemo.md)를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/CreateProceduralSquareWaveGrating](https://psychtoolbox.org/docs/CreateProceduralSquareWaveGrating) · 확인: 2026-12-26 · 관련: [CreateProceduralSineGrating](CreateProceduralSineGrating.md), [CreateProceduralColorGrating](CreateProceduralColorGrating.md), [ProceduralSquareWaveDemo](../PsychDemos/ProceduralSquareWaveDemo.md)</sub>
