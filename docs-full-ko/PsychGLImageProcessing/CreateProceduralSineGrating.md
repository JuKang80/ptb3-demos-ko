# CreateProceduralSineGrating — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CreateProceduralSineGrating
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CreateProceduralSineGrating — GPU 실시간 사인파 격자 프로시저럴 텍스처 생성](../../docs/PsychGLImageProcessing/CreateProceduralSineGrating.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
[gratingid, gratingrect] = CreateProceduralSineGrating(windowPtr, width, height [, backgroundColorOffset =(0,0,0,0)] [, radius=inf][, contrastPreMultiplicator=1])
```

최신 그래픽 하드웨어에서 매우 빠르고 효율적인 방식으로 사인파 격자(sine grating) 자극 패치를 그릴 수 있는 프로시저럴 텍스처를 생성합니다.

- `windowPtr`: 온스크린 창의 핸들입니다.
- `width` × `height`: 격자의 최대 크기(픽셀 단위)이며, 더 정확히는 격자의 수학적 지지 영역(mathematical support) 크기입니다. 여기에 너무 작은 값을 지정하면 격자의 주변부가 잘려 나갑니다. 너무 큰 값을 지정해도 정확성이나 정밀도에는 해가 되지 않지만 성능, 즉 그리기 속도가 떨어집니다. 목적에 맞는 적절한 크기를 사용합니다.
- `backgroundColorOffset`: 선택 인자이며 기본값은 `[0 0 0 0]`입니다. 그려질 격자의 최종 RGBA 색상에 그리기 직전 더해지는 RGBA 오프셋 색상입니다.
- `radius`: 선택 매개변수입니다. 지정하면 반지름이 `radius` 픽셀인 원형 개구부(circular aperture)가 격자에 적용됩니다. 기본적으로 개구부는 적용되지 않습니다.
- `contrastPreMultiplicator`: 선택 인자이며 기본값은 `1`입니다. 이 값은 요청된 `contrast` 값에 스케일링 계수로 미리 곱해집니다. `contrastPreMultiplicator = 0.5`로 지정하면 각 격자의 `contrast` 값이 이 분야의 실무자들이 통상적으로 이해하는 격자의 대비 값과 일치합니다.

이 함수는 다른 모든 텍스처 핸들과 마찬가지로 `Screen('DrawTexture(s)', windowPtr, gratingid, ...)` 함수에 전달할 수 있는 프로시저럴 텍스처 핸들 `gratingid`를 반환합니다. `gratingrect`는 지지 영역의 크기를 나타내는 사각형입니다.

### 격자 패치를 그리는 일반적인 호출 예시 (A typical invocation to draw a grating patch looks like this)

```matlab
Screen('DrawTexture', windowPtr, gratingid, [], dstRect, Angle, [], [], modulateColor, [], [], [phase+180, freq, contrast, 0]);
```

격자 `gratingid`를 창 `windowPtr`의 `dstRect` 위치에 그립니다(`dstRect`를 `[]`로 설정하면 화면 중앙에 그립니다). 공간 왜곡을 피하려면 `dstRect`의 크기가 `gratingrect`와 반드시 같아야 합니다! 예를 들어 `dstRect = OffsetRect(gratingrect, xc, yc)`를 사용해 격자의 중심을 화면 좌표 `(xc, yc)`에 배치할 수 있습니다. `Angle`은 선택적 방향 각도이며 기본값은 `0`도입니다. `modulateColor`는 격자 패치의 기본 색상으로, 기본값은 흰색(즉, 색상이 없고 휘도만 있음)입니다. `[255 0 0]`으로 설정하면 붉은빛의 격자를 얻습니다. `phase`는 도(degree) 단위의 격자 위상, `freq`는 cycles per pixel 단위의 공간 주파수, `contrast`는 격자의 대비입니다.

0도 격자에 대한 수식은 다음과 같습니다:

```matlab
g(x,y) = modulatecolor * contrast * contrastPreMultiplicator * sin(x*2*pi*freq + phase) + Offset
```

서로 다른 격자를 동시에 여러 개 그릴 때는 `Screen('DrawTextures', ...);` 함수를 올바르게 사용해야 합니다. 훨씬 더 빠릅니다!

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/CreateProceduralSineGrating.m`
