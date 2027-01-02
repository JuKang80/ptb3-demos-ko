# MakeTextureDrawShader — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MakeTextureDrawShader
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MakeTextureDrawShader — DrawTexture용 특수 알파·오프셋 텍스처 셰이더 생성](../../docs/PsychGLImageProcessing/MakeTextureDrawShader.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
glsl = MakeTextureDrawShader(windowPtr, shadertype [, backgroundColorOffset = [0,0,0,0]]);
```

`Screen('DrawTexture(s)')`를 통한 일반 텍스처 그리기를 변형하는 특수 이미지 처리 연산을 적용할 수 있는 특수 GLSL 셰이더를 생성하고, 해당 셰이더의 핸들 `glsl`을 반환합니다.

생성된 셰이더는 반환된 `glsl` 인자를 `Screen('MakeTexture', ....., textureShader);` 함수의 선택적 `textureShader` 인자로 전달해 특정 텍스처에 연결할 수 있습니다. 또한 `Screen('DrawTexture(s)', ...);` 함수의 선택적 `textureShader` 인자로 `glsl` 핸들을 전달해 그리기 호출 단위로 적용할 수도 있습니다.

### 필수 인자 (Mandatory arguments)

- `windowPtr`: 셰이더를 연결할 온스크린 창의 핸들입니다.
- `shadertype`: 적용할 셰이더 / 이미지 처리 연산의 유형을 정의하는 이름 문자열입니다. 다음 중 하나를 사용할 수 있습니다:
  - `'SeparateAlphaChannel'`: 알파(Alpha) 값은 `Screen('DrawTexture')` 호출의 `srcRect` 매개변수로 정의된 일반 위치에서 조회합니다. RGB 색상 값은 `auxParameters` 벡터 `[dx, dy, dx2, dy2]`로 제공된 `(dx, dy)` 오프셋과 `(dx2, dy2)` 오프셋만큼 `srcRect`에서 이동한 위치에서 조회합니다.

    `dx`와 `dy`에 0이 아닌 오프셋 값을 지정하면 알파 이미지는 오직 `srcRect`로만 정의된 고정 위치에 유지하면서, 그리기 도중 텍스처 내부의 RGB 또는 휘도(Luminance) 이미지만 "이동(shift)"하거나 "스크롤(scroll)"할 수 있습니다. 이는 고정된 알파 채널 마스크가 적용된 이동 자극(drifting stimulus), 즉 색상 이미지는 움직이고 알파 마스크는 고정되어야 하는 자극을 그릴 때 가장 유용합니다. `(dx2, dy2)` 오프셋을 사용하면 회전을 적용하기 전에 오프셋을 적용할 수 있으며, 이 역시 알파 채널이 아닌 색상 채널에만 적용됩니다.
  - `'PremultipliedAlphaChannel'`: `'SeparateAlphaChannel'`과 동일하지만 알파 값을 프레임버퍼에 기록하지 않고 출력 전에 RGB 색상 픽셀에 미리 곱합니다(premultiplied).

- `backgroundColorOffset` (선택): 기본값은 `[0 0 0 0]`입니다. 텍스처를 그리기 전에 그려질 텍스처의 최종 RGBA 색상에 더할 RGBA 오프셋 색상입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/MakeTextureDrawShader.m`
