# CreateSinglePassImageProcessingShader — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CreateSinglePassImageProcessingShader
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CreateSinglePassImageProcessingShader — DrawTexture용 단일 패스 이미지 처리 셰이더 생성](../../docs/PsychGLImageProcessing/CreateSinglePassImageProcessingShader.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

`Screen('DrawTexture')`와 함께 직접 사용할 단일 패스(single-pass) 이미지 처리 셰이더를 생성합니다.

### 사용법 (Usage)

```matlab
[shader, varargout] = CreateSinglePassImageProcessingShader(windowPtr, shaderType, varargin)
```

창 `windowPtr`에 대해 선택적 유형별 매개변수를 적용한 `shaderType` 유형의 셰이더를 생성합니다. 셰이더 핸들 `shader`와 선택적 기타 속성들을 반환합니다.

### 현재 지원되는 유형 (The following types are currently supported)

#### `'BackgroundMaskOut'`

```matlab
shader = CreateSinglePassImageProcessingShader(windowPtr, 'BackgroundMaskOut', backgroundColor [, tolerance]);
```

- 이 셰이더는 텍스처를 그리면서 모든 `backgroundColor` 픽셀을 제거해 사실상 마스킹(masking out)합니다. `backgroundColor`는 제거할 배경색의 RGB 색상 값을 담은 3성분 `[R, G, B]` 벡터입니다. 3D 색상 공간에서 `backgroundColor`를 중심으로 유클리드 거리 `tolerance` 이내의 모든 색상 값이 배경색으로 간주됩니다. 기본 `tolerance`는 `0.001` 단위이며, 8비트 색상에서는 허용 오차 `0`의 완전 일치를 의미합니다.

#### `'WeightedColorComponentSum'`

```matlab
shader = CreateSinglePassImageProcessingShader(windowPtr, 'WeightedColorComponentSum');
```

- 이 셰이더는 각 입력 텍셀(texel) 위치 `(x,y)`에서 4개 색상 성분(Red, Green, Blue, Alpha)의 색상 값에 대한 가중 합(weighted sum)을 계산한 뒤, 그 결과 스칼라 값을 위치 `(x,y)`의 네 성분(Red, Green, Blue, Alpha) 모두에 출력하여 텍스처를 그립니다. 가중 합에 사용할 가중치는 `Screen('DrawTexture', ...);`의 선택적 `modulateColor` 매개변수로 정의합니다.

위치 `(x,y)`와 색상 채널 R, G, B, A에 대해 `Rin`, `Gin`, `Bin`, `Ain`을 텍스처의 입력 색상 값, `Rout`, `Gout`, `Bout`, `Aout`을 그려지는 출력 색상 값이라고 하면 다음과 같습니다:

```matlab
sum = Rin(x,y) * modulateColor(1) + Gin(x,y) * modulateColor(2) + Bin(x,y) * modulateColor(3) + Ain(x,y) * modulateColor(4);
Rout(x,y) = Gout(x,y) = Bout(x,y) = Aout(x,y) = sum;
```

흥미로운 응용 사례 중 하나는 최대 4개의 "회색조(grayscale)" 이미지 또는 "알파 마스크(alpha mask)"의 선형 결합을 계산하는 것입니다. 4개의 서로 다른 회색조 이미지나 알파 이미지를 한 텍스처의 4개 색상 채널에 저장한 뒤, `modulateColor`의 4개 성분을 선형 결합 가중치로 사용해 해당 텍스처를 그리면 가중치에 따라 4개 입력 레이어가 혼합된 "합성(composite)" 출력 이미지를 얻을 수 있습니다. 이때 `Screen('BlendFunction')`의 선택적 `colorMaskNew` 매개변수를 사용해 이 선형 결합 결과가 실제로 기록될 출력 색상 채널을 선택할 수 있습니다(예: 회색조 이미지는 RGB 채널에만, "모핑된(morphed)" 알파 마스크 이미지는 Alpha 채널에만 기록).

`moglmorpher('morphTexture')` 함수를 사용하면 임의 개수의 입력 이미지 텍스처로 더 일반적인 이미지 모핑을 수행할 수 있지만, "단색(monochromatic)" 이미지가 4개 이하로 충분한 경우 이 셰이더가 해당 작업에 특히 효율적입니다.

### 변경 이력 (History)

- `17.07.2011` `mk`: 최초 작성.
- `24.11.2014` `mk`: `'WeightedColorComponentSum'` 셰이더 지원 추가.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/CreateSinglePassImageProcessingShader.m`
