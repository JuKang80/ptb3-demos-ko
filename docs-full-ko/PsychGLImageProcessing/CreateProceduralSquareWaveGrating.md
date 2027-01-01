# CreateProceduralSquareWaveGrating — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CreateProceduralSquareWaveGrating
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CreateProceduralSquareWaveGrating — GPU 실시간 사각파 격자 프로시저럴 텍스처 생성](../../docs/PsychGLImageProcessing/CreateProceduralSquareWaveGrating.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
[gratingid, gratingrect] = CreateProceduralSquareWaveGrating(windowPtr, width, height [, backgroundColorOffset =(0,0,0,0)] [, radius=inf][, contrastPreMultiplicator=1])
```

최신 그래픽 하드웨어에서 매우 빠르고 효율적인 방식으로 사각파 격자(square wave grating) 자극 패치를 그릴 수 있는 프로시저럴 텍스처를 생성합니다.

- `windowPtr`: 온스크린 창의 핸들입니다.
- `width` × `height`: 격자의 최대 크기(픽셀 단위)이며, 더 정확히는 격자의 수학적 지지 영역(mathematical support) 크기입니다. 여기에 너무 작은 값을 지정하면 격자의 주변부가 잘려 나갑니다. 너무 큰 값을 지정해도 정확성이나 정밀도에는 해가 되지 않지만 성능, 즉 그리기 속도가 떨어집니다. 목적에 맞는 적절한 크기를 사용합니다.
- `backgroundColorOffset`: 선택 인자이며 기본값은 `[0 0 0 0]`입니다. 그려질 격자의 최종 RGBA 색상에 그리기 직전 더해지는 RGBA 오프셋 색상입니다.
- `radius`: 선택 매개변수입니다. 지정하면 반지름이 `radius` 픽셀인 원형 개구부(circular aperture)가 격자에 적용됩니다. 기본적으로 개구부는 적용되지 않습니다.
- `contrastPreMultiplicator`: 선택 인자이며 기본값은 `1`입니다. 이 값은 요청된 `contrast` 값에 스케일링 계수로 미리 곱해집니다. `contrastPreMultiplicator = 0.5`로 지정하면 각 격자의 `contrast` 값이 이 분야의 실무자들이 통상적으로 이해하는 격자의 대비 값과 일치합니다.

이 함수는 다른 모든 텍스처 핸들과 마찬가지로 `Screen('DrawTexture(s)', windowPtr, gratingid, ...)` 함수에 전달할 수 있는 프로시저럴 텍스처 핸들 `gratingid`를 반환합니다. `gratingrect`는 지지 영역의 크기를 나타내는 사각형입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/CreateProceduralSquareWaveGrating.m`
