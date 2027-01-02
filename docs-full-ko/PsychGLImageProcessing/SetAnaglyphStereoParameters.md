# SetAnaglyphStereoParameters — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SetAnaglyphStereoParameters
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SetAnaglyphStereoParameters — 애너글리프 스테레오 채널 게인·모드 실시간 조정](../../docs/PsychGLImageProcessing/SetAnaglyphStereoParameters.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
retval = SetAnaglyphStereoParameters(subcommand, windowPtr, [red green blue]);
```

내장 애너글리프 스테레오(anaglyph stereo) 표시 함수의 매개변수를 실행 중에 변경합니다. 스크립트 실행 중 언제든지 알고리즘의 모든 관련 설정을 바꿀 수 있습니다. 온스크린 창을 열 때 `stereomode` 매개변수를 애너글리프 모드 중 하나로 설정해야 합니다(즉, `6` = Red-Green 애너글리프, `7` = Green-Red, `8` = Red-Blue, `9` = Blue-Red 중 하나이며, Red-Green은 "좌안은 빨강 채널에 표시, 우안은 초록 채널에 표시"를 뜻합니다).

애너글리프 스테레오는 다음 설정 시퀀스를 사용해 각 뷰 채널의 끝에 애너글리프 셰이더를 추가한 경우 스테레오 모드 2, 3, 4, 5, 10에서도 동작합니다:

```matlab
PsychImaging('AddTask', 'LeftView', 'DisplayColorCorrection', 'AnaglyphStereo')
PsychImaging('AddTask', 'RightView', 'DisplayColorCorrection', 'AnaglyphStereo')
```

다만 이러한 "비순수(non-pure)" 특수 애너글리프 모드에서는 여기에 나열된 명령 중 일부만 동작하며, 구체적으로 고급 애너글리프 표시용 하위 함수(`'ColorAnaglyphMode'` 및 관련 함수)만 지원됩니다. 반전 모드(inverted mode), 단순 모드(simple mode), NTSC 가중치 변경, 단순 게인 설정은 이 구성에서 동작하지 않습니다.

또한 온스크린 창을 구성하고 열 때 `PsychImaging()` 명령을 사용해 Psychtoolbox 이미지 처리 파이프라인을 활성화해야 합니다.

예시:

```matlab
PsychImaging('PrepareConfiguration');
stereomode = 6;
windowPtr = PsychImaging('OpenWindow', screenid, bgcolor, [], [], [], stereomode);
```

이미징 파이프라인의 개요는 `help PsychImaging`과 `help PsychGLImageProcessing`을 참고합니다.

## 매개변수와 의미 (Parameters and their meaning)

`windowPtr`은 애너글리프 스테레오 온스크린 창의 핸들입니다.

### `subcommand`는 다음 중 하나일 수 있습니다

- `'LeftGains'`: 좌안 채널 계산을 위한 채널별 색 게인을 (선택적 벡터 `[red green blue]`로) 지정합니다. 이를 통해 사용 중인 애너글리프 안경과 모니터의 발광/필터 특성에 최적으로 맞추어 출력 색상을 조정함으로써 고스팅(ghosting) / 시각적 크로스토크(visual crosstalk)를 줄일 수 있습니다. 예시:

  ```matlab
  SetAnaglyphStereoParameters('LeftGains', win, [1.0 0.0 0.0]);
  ```

  이는 좌안 이미지의 빨강 게인을 `1.0`으로 설정하고 초록·파랑 채널로의 좌안 이미지 출력을 비활성화합니다. Red-Green 또는 Red-Blue 애너글리프의 기본 설정으로, 좌안 뷰는 빨강 채널로만 출력됩니다.

  이 명령은 항상 기존 게인을 3요소 벡터로 반환합니다.

- `'RightGains'`: `'LeftGains'`와 동일하지만 우안 이미지에 적용합니다:

  ```matlab
  SetAnaglyphStereoParameters('RightGains', win, [0.0 0.7 0.0]);
  ```

  이는 초록 채널을 70% 출력 강도로 설정하고 빨강 및 파랑 채널을 비활성화합니다. Red-Green 애너글리프 스테레오의 전형적인 설정으로, 우안 이미지는 초록 색 채널에만 기록하되 사람 눈의 더 높은 초록 민감도를 보정하기 위해 출력 강도를 낮춥니다.

- `'ColorToLuminanceWeights'`: 색상을 휘도(luminance)로 변환하는 가중치를 설정합니다. PTB는 색 채널에 분배하기 전에 모든 컬러 이미지를 다음 공식으로 순수 휘도(회색조, greyscale) 이미지로 변환합니다:

  `Luminance = redvalue * redweight + bluevalue * blueweight + greenvalue * greenweight`

  기본 빨강·초록·파랑 가중치는 `(0.3, 0.59, 0.11)`이므로 `L = 0.3*red + 0.59*green + 0.11*blue`입니다. 이는 NTSC 표준에 따른 값입니다. 다음 명령으로 가중치를 변경할 수 있습니다:

  ```matlab
  SetAnaglyphStereoParameters('ColorToLuminanceWeights', win, [redweight greenweight blueweight]);
  ```

  이 명령은 항상 기존 가중치를 3요소 벡터로 반환합니다.

- `'BackgroundColorBias'`: 반전 애너글리프(inverted anaglyph) 모드의 "배경색(background color)"을 설정합니다. 이 색 값은 각 픽셀에 더해집니다. 기본값은 0(바이어스 없는 표시)입니다. 반전 모드에서는 기본 배경이 밝게 출력되도록 보통 최대 출력 강도로 설정합니다.

- `'InvertedMode'`: 반전 표시 모드로 전환합니다(즉, `'BackgroundColorBias'`와 색 게인을 적절하게 설정합니다). 이미지가 사진 네거티브(photo-negative)처럼 반전되어 표시됩니다. 점이나 선처럼 희소한(sparse) 자극인 경우 고스팅 아티팩트를 줄일 수 있습니다. 이 기법은 Massimiliano di Luca가 제안했습니다.

- `'NormalMode'`: 반전 모드에서 일반 애너글리프 모드로 전환합니다. 배경색 바이어스는 0으로, 게인은 양수로 설정됩니다.

### 애너글리프에서 컬러 이미지의 색 재현 (Color reproduction in color images with Anaglyphs)

```matlab
SetAnaglyphStereoParameters('ColorAnaglyphMode', win [,LeftMatrix] [,RightMatrix] [, Gamma]);
```

출력 색상을 다음과 같이 계산하는 더 유연한 애너글리프 구현으로 전환합니다:

```matlab
[redout, greenout, blueout]' = LeftMatrix * [leftred, leftgreen, leftblue]' + RightMatrix * [rightred, rightgreen, rightblue]'
```

여기서 각 항목의 의미는 다음과 같습니다:
- `[redout, greenout, blueout]`: 최종 애너글리프 색상 픽셀
- `[leftred, leftgreen, leftblue]`: 입력 좌안 픽셀 색상
- `[rightred, rightgreen, rightblue]`: 입력 우안 픽셀 색상
- `LeftMatrix` 및 `RightMatrix`: 3×3 색 가중치 행렬

`Gamma`를 지정하면 `redout` 색상에 지정한 `Gamma` 값으로 감마 보정(`redout = redout ^ Gamma`)을 적용합니다.

이미 여러 세트의 행렬과 감마 가중치가 정의되어 있으며 다음 이름으로 선택할 수 있습니다:

```matlab
SetAnaglyphStereoParameters('OptimizedColorAnaglyphMode', win);
SetAnaglyphStereoParameters('FullColorAnaglyphMode', win);
SetAnaglyphStereoParameters('HalfColorAnaglyphMode', win);
SetAnaglyphStereoParameters('GrayAnaglyphMode', win);
```

선택 가능한 이 네 가지 프리셋의 아이디어와 행렬/감마 값은 다음 웹사이트에서 가져왔습니다:

`http://mitglied.lycos.de/stereo3d/anaglyphcomparison.htm`

### 오버레이 지원 (Overlay support)

피험자에게 보여줄 텍스트 지시문, 응시점(fixation dots) 등을 위해 별도의 모노스코픽 오버레이 창이 필요하다면 다음 호출로 생성할 수 있습니다:

```matlab
overlaywindow = SetAnaglyphStereoParameters('CreateMonoOverlay', win);
```

이는 전체 화면 `overlaywindow`를 생성합니다. 다른 창과 마찬가지로 이 창에 그림을 그릴 수 있습니다. 이 창의 내용은 애너글리프 변환을 거치지 않고 최종 애너글리프 이미지 위에 겹쳐 표시됩니다(overlaid). 이 오버레이의 알파(alpha) 색 값이 0인 영역에서는 자극이 보이고, 알파 값이 0보다 큰 영역에서는 오버레이 이미지가 표시됩니다.

```matlab
overlaywindow = SetAnaglyphStereoParameters('CreateGreenOverlay', win);
overlaywindow = SetAnaglyphStereoParameters('CreateBlueOverlay', win);
```

위 두 호출은 오버레이 정보를 초록 색 채널 또는 파랑 색 채널에만 배치할 수 있게 하며, 이는 각각 Red-Blue 또는 Red-Green 컬러 애너글리프 스테레오에서 사용되지 않는 채널입니다.

- `'GetHandle'`: 애너글리프 셰이더의 GLSL 핸들을 반환합니다. 셰이더 자체를 수정하거나 직접 작성한 사용자 지정 셰이더로 교체할 수 있습니다. OpenGL 전문가 전용입니다!

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/SetAnaglyphStereoParameters.m`
