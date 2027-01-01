# CreateProceduralColorGrating — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CreateProceduralColorGrating
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CreateProceduralColorGrating — 두 색상 간 사인/사각파 컬러 격자 프로시저럴 텍스처 생성](../../docs/PsychGLImageProcessing/CreateProceduralColorGrating.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
[id, rect, shader] = CreateProceduralColorGrating(windowPtr, width, height [, color1=[1 0 0]] [, color2=[0 1 0]] [, radius=0])
```

두 색상 사이에서 변하는 사인파(sinusoidal) 또는 사각파(square) 격자를 생성할 수 있는 프로시저럴 컬러 격자 셰이더(procedural color grating shader)입니다.

### 입력값 (INPUT VALUES)

- `width`, `height`: GLSL 셰이더의 "가상 크기(virtual size)"입니다.
- `color1`, `color2`: 격자의 정점(peak)들이 그 사이를 오가는 두 색상입니다. 실행 시(`ProceduralColorGratingDemo` 참고) `baseColor` 매개변수를 전달할 수 있으며, `color1`과 `color2`는 `contrast` 매개변수를 통해 이 `baseColor`로부터 변조됩니다. `contrast`가 `0`이면 `color1`과 `color2`는 모두 `baseColor`와 같습니다. `contrast`가 커질수록 각 색상이 `baseColor`와 혼합되며, `contrast`가 `1`에 도달하면 격자의 정점이 정확히 `color1`과 `color2`가 됩니다. 색상 혼합에는 OpenGL의 `mix` 명령이 사용됩니다.
- `radius`: 픽셀 단위로 크기를 지정하는 선택적 날카로운 경계의 원형 마스크(hard-edged circular mask)입니다.

### 반환값 (RETURN VALUES)

- `id`: 텍스처 포인터(texture pointer)입니다.
- `rect`: 텍스처의 크기와 형태를 나타내는 사각형(rect)입니다.
- `shader`: GLSL 셰이더 핸들로, 텍스처 생성 이후 `glUniform` 명령을 사용해 `color1`, `color2` 또는 `radius`를 수정하고자 할 때 유용합니다.

### 그리기 수정자 (DRAWING MODIFIERS)

`Screen('DrawTexture|s')`를 사용해 이 셰이더를 그릴 때 다음 추가 값을 전달할 수 있습니다:

- `baseColor`: `color1`과 `color2`가 혼합되는 기준 색상(base color)입니다.
- `contrast`: `baseColor`에서 `color1` 및 `color2`로 혼합되는 정도입니다.
- `sigma`: 스무딩(smoothing) 값입니다. `sigma == -1`이면 사인파 격자가 생성되며, `sigma >= 0`이면 가장자리에 `sigma` 값만큼 스무딩이 적용된 사각파 격자가 생성됩니다.

### 텍스처 세부 정보 (TEXTURE DETAILS)

색상 블렌딩(각 색상을 `baseColor`와 블렌딩한 뒤 두 색상을 서로 블렌딩함)에는 GLSL `mix` 함수가 사용됩니다. `mix`는 가중치 `a`를 사용해 `x`와 `y` 사이를 선형 보간(linear interpolation)합니다. 반환값은 다음과 같이 계산됩니다:

$$x \times (1 - a) + y \times a$$

자세한 내용은 `http://docs.gl/sl4/mix`를 참고합니다.

스무딩에는 에르미트 보간(hermite interpolation)을 사용하는 GLSL `smoothstep` 함수가 사용됩니다. 사각파 격자 가장자리에 약간의 스무딩을 적용하면 사각파 격자가 이동(drift)할 때 발생하는 점프 아티팩트(jumping artifacts)를 줄일 수 있습니다. 자세한 내용은 `http://docs.gl/sl4/smoothstep`을 참고합니다.

함께 보기: `CreateProceduralSineGrating`, `CreateProceduralSineSquareGrating`

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/CreateProceduralColorGrating.m`
