# CreateProceduralSmoothedApertureSineGrating — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CreateProceduralSmoothedApertureSineGrating
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CreateProceduralSmoothedApertureSineGrating — 부드러운 원형 경계 사인파 격자 생성](../../docs/PsychGLImageProcessing/CreateProceduralSmoothedApertureSineGrating.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
[gratingid, gratingrect] = CreateProceduralSmoothedApertureSineGrating(windowPtr, width, height [, backgroundColorOffset =(0,0,0,0)] [, radius=inf] [, contrastPreMultiplicator=1] [, sigma=0] [, useAlpha=0] [, method=0])
```

최신 그래픽 하드웨어에서 매우 빠르고 효율적인 방식으로 부드러운 개구부(smoothed aperture)를 가진 사인파 격자 자극 패치를 그릴 수 있는 프로시저럴 텍스처를 생성합니다.

- `windowPtr`: 온스크린 창의 핸들입니다.
- `width` × `height`: 격자의 최대 크기(픽셀 단위)이며, 더 정확히는 격자의 수학적 지지 영역(mathematical support) 크기입니다. 여기에 너무 작은 값을 지정하면 격자의 주변부가 잘려 나갑니다. 너무 큰 값을 지정해도 정확성이나 정밀도에는 해가 되지 않지만 성능, 즉 그리기 속도가 떨어집니다. 목적에 맞는 적절한 크기를 사용합니다.
- `backgroundColorOffset`: 선택 인자이며 기본값은 `[0 0 0 0]`입니다. 그려질 격자의 최종 RGBA 색상에 그리기 직전 더해지는 RGBA 오프셋 색상입니다.
- `radius`: 선택 매개변수입니다. 지정하면 반지름이 `radius` 픽셀인 원형 개구부(circular aperture)가 격자에 적용됩니다. 기본적으로 개구부는 적용되지 않습니다.
- `contrastPreMultiplicator`: 선택 인자이며 기본값은 `1`입니다. 이 값은 요청된 `contrast` 값에 스케일링 계수로 미리 곱해집니다. `contrastPreMultiplicator = 0.5`로 지정하면 각 격자의 `contrast` 값이 이 분야의 실무자들이 통상적으로 이해하는 격자의 대비 값과 일치합니다.
- `sigma`: 선택 인자입니다. 픽셀 단위의 가장자리 스무딩(edge smoothing) 값이며 기본값은 `0`입니다.
- `useAlpha`: 선택 인자이며 기본값은 `0`입니다. 스무딩 채널로 색상(`0`)을 사용할지 알파(`1`)를 사용할지 지정합니다. 기본값은 `0`(색상)입니다.
- `method`: 선택 인자입니다. 코사인(`0`), `smoothstep`(`1`) 또는 역 `smoothstep`(`2`) 중 어떤 스무딩 함수를 사용할지 지정합니다. 기본값은 `0`(코사인)입니다.

이 함수는 다른 모든 텍스처 핸들과 마찬가지로 `Screen('DrawTexture(s)', windowPtr, gratingid, ...)` 함수에 전달할 수 있는 프로시저럴 텍스처 핸들 `gratingid`를 반환합니다. `gratingrect`는 지지 영역의 크기를 나타내는 사각형입니다.

### 격자 패치를 그리는 일반적인 호출 예시 (A typical invocation to draw a grating patch looks like this)

```matlab
Screen('DrawTexture', windowPtr, gratingid, [], dstRect, Angle, [], [], modulateColor, [], [], [phase+180, freq, contrast, 0]);
```

격자 `gratingid`를 창 `windowPtr`의 `dstRect` 위치에 그립니다(`dstRect`를 `[]`로 설정하면 화면 중앙에 그립니다). 공간 왜곡을 피하려면 `dstRect`의 크기가 `gratingrect`와 반드시 같아야 합니다! 예를 들어 `dstRect = OffsetRect(gratingrect, xc, yc)`를 사용해 격자의 중심을 화면 좌표 `(xc, yc)`에 배치할 수 있습니다. `Angle`은 선택적 방향 각도이며 기본값은 `0`도입니다. `modulateColor`는 격자 패치의 기본 색상으로, 기본값은 흰색(즉, 색상이 없고 휘도만 있음)입니다. `[255 0 0]`으로 설정하면 붉은빛의 격자를 얻습니다. `phase`는 도(degree) 단위의 격자 위상, `freq`는 cycles per pixel 단위의 공간 주파수, `contrast`는 격자의 대비입니다.

### 개구부가 없는 0도 격자의 경우 (`radius = inf`)

```matlab
g(x,y) = modulatecolor * contrast * contrastPreMultiplicator * sin(x*2*pi*freq + phase) + Offset
```

주의(NOTE): 이 변조는 알파(Alpha) 채널에도 함께 적용됩니다. 따라서 알파 블렌딩(alpha blending)을 사용한다면 알파 채널 역시 사인파로 변조되는 것을 원하지 않을 경우 `modulateColor`의 알파 성분(또는 `globalAlpha` 매개변수)을 `0`으로 설정하는 등 이를 반드시 고려해야 합니다! 그런 다음 `backgroundColorOffset`의 알파 성분을 사용해 상수 알파 값을 기록할 수 있습니다. 또는 `Screen('BlendFunction', ...)`으로 색상 쓰기 마스크(color write mask)를 설정해 알파 채널 갱신을 막을 수도 있습니다.

개구부가 있는(`radius`가 유한한 값인) 0도 격자에서 `useAlpha`가 `0` 또는 `false`인 경우:

```matlab
g(x,y) = modulatecolor * contrast * contrastPreMultiplicator * sin(x*2*pi*freq + phase) * weight(dist(x,y), radius, sigma) + Offset
```

`weight(dist(x,y), radius, sigma)`는 중심으로부터의 거리 `dist(x,y)`가 `radius - sigma` 이내인 원 내부 위치에서는 `1.0`을 갖고, `radius - sigma`와 `radius` 사이의 원 내부 위치에서는 `0.0`으로 감쇠하는 가중치 함수입니다. 즉, 사인파 격자는 `radius` 안쪽 경계에서 `sigma` 픽셀 범위에 걸쳐 대비가 `0`으로 "서서히 사라집니다(fade out)". 구체적인 `weight()` 함수는 `method` 매개변수로 선택할 수 있으며, 코사인 감쇠 또는 선형 감쇠 형태를 따릅니다.

이 경우에도 알파 채널 역시 동일한 방식으로 영향을 받습니다.

개구부가 있는(`radius`가 유한한 값인) 0도 격자에서 `useAlpha`가 `1` 또는 `true`인 경우:

```matlab
g(x,y).rgb = modulatecolor.rgb * contrast * contrastPreMultiplicator * sin(x*2*pi*freq + phase) + Offset.rgb
```

보다시피 RGB 색상 채널은 개구부가 적용되지 않은 상태로 계산되며, 대신 개구부 가중치 함수가 알파 채널에만 적용됩니다:

```matlab
g(x,y).a = modulateColor.a * weight(dist(x,y), radius, sigma) + Offset.a
```

이 모드는 감쇠 효과를 실제로 적용하기 위해 알파 블렌딩을 활성화한 경우에만 의미가 있습니다!

서로 다른 격자를 동시에 여러 개 그릴 때는 `Screen('DrawTextures', ...);` 함수를 올바르게 사용해야 합니다. 훨씬 더 빠릅니다!

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/CreateProceduralSmoothedApertureSineGrating.m`
