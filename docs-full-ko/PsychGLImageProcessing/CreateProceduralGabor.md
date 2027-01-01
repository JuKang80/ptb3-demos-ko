# CreateProceduralGabor — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CreateProceduralGabor
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CreateProceduralGabor — GPU 실시간 가보(Gabor) 패치 프로시저럴 텍스처 생성](../../docs/PsychGLImageProcessing/CreateProceduralGabor.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
[gaborid, gaborrect] = CreateProceduralGabor(windowPtr, width, height [, nonSymmetric=0][, backgroundColorOffset =(0,0,0,0)][, disableNorm=0][, contrastPreMultiplicator=1][, validModulationRange=[-2,2]])
```

최신 그래픽 하드웨어에서 매우 빠르고 효율적인 방식으로 가보(Gabor) 자극 패치를 그릴 수 있는 프로시저럴 텍스처(procedural texture)를 생성합니다.

이 함수는 OpenGL 셰이딩 언어(OpenGL shading language)와 버텍스·프래그먼트 셰이더(vertex- and fragment shaders)를 지원하는 GPU에서 동작합니다. 이 함수의 사용 예시는 `ProceduralGaborDemo`와 `ProceduralGarboriumDemo`를 참고합니다. `ProceduralGaborDemo`는 단일 가보 그리기를 보여 주며, 이 방식의 올바른 동작과 정확도를 검증하기 위한 속도 벤치마크와 정확성 테스트도 수행할 수 있습니다. `ProceduralGarboriumDemo`는 서로 다른 매개변수를 가진 수많은 가보 패치를 매우 빠르고 효율적으로 그리는 방법을 보여 줍니다.

### 매개변수와 의미 (Parameters and their meaning)

- `windowPtr`: 온스크린 창의 핸들입니다.
- `width` × `height`: 가보의 최대 크기(픽셀 단위)이며, 더 정확히는 가보의 수학적 지지 영역(mathematical support) 크기입니다. 여기에 너무 작은 값을 지정하면 가보의 주변부가 잘려 나갑니다. 너무 큰 값을 지정해도 정확성이나 정밀도에는 해가 되지 않지만 성능, 즉 그리기 속도가 떨어집니다. 목적에 맞는 적절한 크기를 사용합니다.
- `nonSymmetric`: 선택 인자이며 기본값은 `0`입니다. `0`이 아닌 값을 지정하면 가우시안 포락선(gaussian hull)이 완전한 원형 대칭이 아니라 더 일반적인 타원형(ellipsoid)인 가보를 그리겠다는 뜻입니다. 생성된 프로시저럴 텍스처는 추가 `spatial aspect ratio` 매개변수를 반영하게 되며, 그 대신 계산량이 늘어나 그리기 속도가 느려집니다.
- `backgroundColorOffset`: 선택 인자이며 기본값은 `[0 0 0 0]`입니다. 그려질 가보의 최종 RGBA 색상에 그리기 직전 더해지는 RGBA 오프셋 색상입니다.
- `disableNorm`: 선택 인자이며 기본값은 `0`입니다. `1`로 설정하면 특수 곱셈 정규화 항 `normf = 1/(sqrt(2*pi) * sc)`가 계산된 가보에 적용되지 않습니다. 기본값(`0`)에서는 이 항이 적용됩니다. 이 항은 가보의 전체 진폭을 정규화하는 합리적인 방법으로 보이지만 가보의 표준 정의에는 포함되지 않으므로, 이 정규화를 비활성화할 수 있도록 제공합니다.
- `contrastPreMultiplicator`: 선택 인자이며 기본값은 `1`입니다. 이 값은 요청된 `contrast` 값에 스케일링 계수로 미리 곱해집니다.
- `validModulationRange`: 선택 인자이며 기본값은 `[-2, +2]`입니다. 가보 변조(modulation) 값이 클램핑되는 범위입니다. 가보 변조 값은 `-1`에서 `+1` 사이에서만 변할 수 있으므로 기본 설정 `-2 <= x <= +2`는 어떠한 제한이나 클램핑도 적용하지 않음을 뜻합니다. 예를 들어 `[0, 2]`로 설정하면 출력 가보 패치에 음수 값을 허용하지 않고 양의 "반파(half-wave)"만 허용하게 됩니다. 이 분야의 실무자들에 따르면 가보에 색상을 더할 때 이 설정이 중요합니다.

### 마이켈슨 대비 (Michelson contrast)

정규화된 `0`~`1` 색상 범위를 사용하고 아래 `modulateColor`를 단위 값(예: `modulateColor = [1 1 1 0]`)으로 선택하며 `globalAlpha`를 생략하거나 기본값 `1.0`으로 두면 다음 사항이 적용됩니다:

`disableNorm` 매개변수를 `1`로 설정해 내장 `normf` 정규화를 비활성화하고 `contrastPreMultiplicator = 0.5`로 지정하면, 각 가보의 `contrast` 값이 이 분야의 실무자들이 통상적으로 이해하는 가보의 대비 값과 일치합니다. 구체적으로, `0.5`(=50%) 회색 배경과 올바르게 감마 보정/선형화된 디스플레이를 가정할 때, 아래에서 설명하는 대로 `Screen('DrawTexture', ...)`에 전달하는 `contrast` 값으로 마이켈슨 대비(Michelson contrast)를 직접 지정할 수 있습니다:

```matlab
contrast = (Imax - Imin) / (Imin + Imax)
```

물론 서로 겹치지 않고 독립된 가보를 가정하며, 패치의 최솟값이나 최댓값이 패치 중심에 놓이도록 적절한 위상 이동(phase shift)이 주어졌을 때 마이켈슨 대비가 가보 패치의 최댓값과 최솟값에 대응합니다.

이 함수는 다른 모든 텍스처 핸들과 마찬가지로 `Screen('DrawTexture(s)', windowPtr, gaborid, ...)` 함수에 전달할 수 있는 프로시저럴 텍스처 핸들 `gaborid`를 반환합니다. `gaborrect`는 가보 지지 영역의 크기를 나타내는 사각형입니다.

### 단일 가보 패치를 그리는 일반적인 호출 예시 (A typical invocation to draw a single gabor patch may look like this)

```matlab
Screen('DrawTexture', windowPtr, gaborid, [], dstRect, Angle, [], [], modulateColor, [], kPsychDontDoRotation, [phase+180, freq, sc, contrast, aspectratio, 0, 0, 0]);
```

가보 `gaborid`를 창 `windowPtr`의 `dstRect` 위치에 그립니다(`dstRect`를 `[]`로 설정하면 화면 중앙에 그립니다). 공간 왜곡(spatial distortions)을 피하려면 `dstRect`의 크기가 `gaborrect`와 반드시 같아야 합니다! 예를 들어 `dstRect = OffsetRect(gaborrect, xc, yc)`를 사용해 가보의 중심을 화면 좌표 `(xc, yc)`에 배치할 수 있습니다.

가보의 정의는 대체로 Wikipedia의 정의를 따르며, 이 루틴이 수행하는 계산과 정확히 동일한 참조 MATLAB 구현은 `ProceduralGaborDemo` 소스 코드에서 확인할 수 있습니다.

- Wikipedia 정의(가독성이 좋음): `http://en.wikipedia.org/wiki/Gabor_filter`
- 이 함수에 대한 심층 논의가 담긴 Psychtoolbox 포럼 메시지 9174: `http://groups.yahoo.com/group/psychtoolbox/message/9174`

각 인자의 의미는 다음과 같습니다:

- `Angle`: 선택적 방향 각도(도 단위, `0`~`360`)이며 기본값은 `0`도입니다.
- `modulateColor`: 가보 패치의 기본 색상입니다. 기본값은 흰색으로, 즉 가보는 색상이 없고 휘도(luminance)만 가집니다. `[255 0 0]`으로 설정하면 붉은빛의 가보를 얻습니다.
- `phase`: 가보 사인 격자의 위상(도 단위)입니다.
- `freq`: 공간 주파수(cycles per pixel)입니다.
- `sc`: 가보의 가우시안 포락선 함수(gaussian hull function)에 대한 공간 상수(spatial constant), 즉 지수 함수의 "sigma" 값입니다.
- `contrast`: 강도 단위(intensity units)로 나타낸 가보의 진폭으로, 평가된 가보 수식의 값을 색상 값으로 변환하기 전에 곱하는 계수입니다. 여기서 `contrast`라는 용어는 다소 오해의 소지가 있을 수 있습니다.
- `aspectratio`: 가보 포락선의 종횡비(aspect ratio)를 정의합니다. `CreateProceduralGabor()` 호출 시 `nonSymmetric` 플래그를 `1`로 설정하지 않았다면 이 매개변수는 무시됩니다.

서로 다른 가보를 동시에 여러 개 그릴 때는 `Screen('DrawTexture', ...);` 대신 `Screen('DrawTextures', ...);` 함수를 올바르게 사용해야 합니다. 훨씬 더 빠릅니다!

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/CreateProceduralGabor.m`
