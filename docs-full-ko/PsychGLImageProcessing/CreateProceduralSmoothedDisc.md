# CreateProceduralSmoothedDisc — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CreateProceduralSmoothedDisc
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CreateProceduralSmoothedDisc — 경계가 부드러운 원판 프로시저럴 텍스처 생성](../../docs/PsychGLImageProcessing/CreateProceduralSmoothedDisc.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
[discid, discrect] = CreateProceduralSmoothedDisc(windowPtr, width, height [, backgroundColorOffset =(0,0,0,0)] [, radius=inf] [, sigma=11] [, useAlpha=1] [, method=1])
```

최신 그래픽 하드웨어에서 매우 빠르고 효율적인 방식으로 경계가 부드러운 원판(smoothed disc)을 그릴 수 있는 프로시저럴 텍스처를 생성합니다.

- `windowPtr`: 온스크린 창의 핸들입니다.
- `width` × `height`: 자극의 최대 크기(픽셀 단위)이며, 더 정확히는 수학적 지지 영역(mathematical support) 크기입니다. 여기에 너무 작은 값을 지정하면 주변부가 잘려 나갑니다. 너무 큰 값을 지정해도 정확성이나 정밀도에는 해가 되지 않지만 성능, 즉 그리기 속도가 떨어집니다. 목적에 맞는 적절한 크기를 사용합니다.
- `backgroundColorOffset`: 선택 인자이며 기본값은 `[0 0 0 0]`입니다. 그려질 자극의 최종 RGBA 색상에 그리기 직전 더해지는 RGBA 오프셋 색상입니다.
- `radius`: 지정하면 반지름이 `radius` 픽셀인 원형 개구부(circular aperture)가 적용됩니다. 기본적으로 개구부 크기는 `width`와 같습니다.
- `sigma`: 픽셀 단위의 가장자리 스무딩(edge smoothing) 값입니다.
- `useAlpha`: 스무딩 채널로 색상(`0`)을 사용할지 알파(`1`)를 사용할지 지정합니다.
- `method`: 코사인(`0`) 또는 `smoothstep`(`1`) 함수 중 어느 것을 사용할지 지정합니다. `2`를 전달하면 `smoothstep`이 반전되어 마스크(mask)로 활용할 수 있습니다(예시는 `ProceduralSmoothedDiscMaskDemo.m` 참고).

이 함수는 다른 모든 텍스처 핸들과 마찬가지로 `Screen('DrawTexture(s)', windowPtr, id, ...)` 함수에 전달할 수 있는 프로시저럴 텍스처 핸들을 반환합니다. `discrect`는 지지 영역의 크기를 나타내는 사각형입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/CreateProceduralSmoothedDisc.m`
