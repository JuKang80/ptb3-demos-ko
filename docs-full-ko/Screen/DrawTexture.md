# Screen('DrawTexture') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-DrawTexture
> 확인 날짜: 2026-12-26
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (MIT/GPL 원저작자 귀속)
> 실기 검증: 미검증 (문서 번역 기준)
> 요약본: [Screen('DrawTexture')](../../docs/Screen/DrawTexture.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('DrawTexture', windowPointer, texturePointer [,sourceRect] [,destinationRect] [,rotationAngle] [, filterMode] [, globalAlpha] [, modulateColor] [, textureShader] [, specialFlags] [, auxParameters]);
```

`'texturePointer'`로 지정한 텍스처를 `'windowPointer'`로 지정한 대상 창에 그립니다. OS X Psychtoolbox에서는 애니메이션 도중 이미지를 빠르게 그리기 위해 텍스처가 오프스크린 창을 대체합니다.

> [역주] 원문에 `"In the the OS X Psychtoolbox"`로 `"the"`가 중복 표기되어 있으며, 바로 뒤 문장 앞의 공백도 누락되어 있습니다(`"animation.'sourceRect'"`). 또한 `"OS X Psychtoolbox"`는 구버전 표기이며 현재 모든 OS의 OpenGL 기반 PTB-3에 공통 적용됩니다.

`'sourceRect'`는 텍스처에서 그릴 직사각형 부분 영역을 지정합니다(기본값은 전체 텍스처).

`'destinationRect'`는 텍스처가 그려질 창 내의 직사각형 부분 영역을 정의합니다. 기본값은 화면 중앙입니다.

> [역주] 원문에 `"This defaultsto centered on the screen."`으로 `"defaultsto"`(`defaults to` 띄어쓰기 누락)가 있습니다.

`'rotationAngle'`은 텍스처를 회전하여 그릴 때의 회전 각도를 도(degree) 단위로 지정합니다(기본값 `0`도 = 정립).

`'filterMode'`는 텍스처가 확대되거나 축소되거나 이동되어 그려질 때(예: `sourceRect`와 `destinationRect`의 크기가 다르거나 `sourceRect`가 소수 픽셀 값을 지정할 때) 픽셀 색상 값을 어떻게 계산할지를 지정합니다.
- `0` = 최근접 이웃(Nearest neighbour) 필터링
- `1` = 이중선형(Bilinear) 필터링 — 이것이 기본값입니다.
- 값 `2` 또는 `3`은 향상된 품질을 위해 OpenGL 밉매핑(mip-mapping) 사용을 선택합니다.
  - `2` = 가장 가까운 밉맵(mipmap) 레벨에 대한 이중선형 필터링
  - `3` = 밉맵 레벨 간 삼중선형(Trilinear) 필터링
- `4` = 가장 가까운 밉맵 레벨에 대한 최근접 이웃 필터링
- `5` = 최근접 이웃 필터링 및 밉맵 레벨 간 선형 보간

밉맵 필터링은 `GL_TEXTURE_2D` 텍스처에서만 지원됩니다(아래의 `'specialFlags'` 플래그 `1` 설명을 참고하십시오).

> [역주] 원문에는 `"see description of 'specialFlags' flag 1 below"`(아래의 `'specialFlags'` 플래그 1 설명 참고)라고 적혀 있으나, `GL_TEXTURE_2D` 생성을 지정하는 `specialFlags == 1` 설명은 본 문서 아래쪽이 아니라 [`Screen('MakeTexture')`](MakeTexture.md) 문서에 있습니다.

`GL_TEXTURE_2D` 형식을 사용하는 경우 음수 `filterMode` 값 역시 흐릿한(blurred) 텍스처를 빠르게 그리기 위해 밉매핑을 사용합니다. 밉맵은 본질적으로 이미지 해상도 피라미드이며, `filterMode` 값은 그 피라미드에서 특정 계층(layer)을 선택합니다. 값 `-1`은 가장 높은 해상도 계층을 그리고, 값 `-2`는 절반 해상도 계층을, 값 `-3`은 1/4 해상도 계층을 그리는 식입니다. 각 계층은 직전 계층의 절반 해상도를 갖습니다.

> [역주] 원문에 `"the preceeding layer"`로 `"preceeding"`(`preceding`의 오타)이 있습니다.

이를 통해 예를 들어 시선 연동(gaze-contingent) 디스플레이 등에서 흐릿하거나 저역 통과(low-pass) 필터링된 이미지를 매우 빠르게 그릴 수 있습니다. 그러나 다운샘플링(downsampling)에 쓰이는 필터 함수는 시스템에 따라 다르며 그래픽 카드마다 달라질 수 있습니다(다만 박스 필터(box-filter)가 가장 흔한 유형입니다). 명확히 정의된 필터 함수가 필요하다면, 다운샘플링 함수의 수학적 특성을 완전히 제어할 수 있도록 대신 직접 작성한 GLSL 셰이더를 사용하십시오. 다만 이 경우 성능 저하가 발생합니다.

`'globalAlpha'`는 블렌딩 시 텍스처 전체에 적용할 전역 알파 투명도 값입니다. 범위는 `0` = 완전 투명부터 `1` = 완전 불투명까지이며 기본값은 `1`입니다. 알파 채널과 `globalAlpha`가 모두 제공되면 최종 알파는 두 값의 곱이 됩니다.

`'modulateColor'`는 제공될 경우 `'globalAlpha'` 값을 덮어씁니다. `'modulateColor'`가 지정되면 `'globalAlpha'` 값은 무시됩니다. `'modulateColor'`는 텍스처 전체에 적용되는 전역 색상이 되며, 즉 각 색상 채널을 변조합니다. 예를 들어 `modulateColor = [128 255 0]`은 초록 채널과 알파 채널은 건드리지 않은 채 파랑 채널에는 `0`을 곱해 파랑 강도를 `0`으로 만들고, 빨강 채널의 각 텍셀(texel)에는 `128/255`를 곱해 강도를 `50%`로 줄입니다. `'modulateColor'`의 가장 흥미로운 활용법은 선택 가능한 색상의 임의의 복잡한 도형을 그리는 것입니다. 임의의 모양을 가진 순백색 휘도 텍스처(필요하다면 알파 채널 포함)를 생성한 다음, `'modulateColor'`를 원하는 색상과 전역 알파 값으로 설정하여 그리기만 하면 됩니다.

`'textureShader'` (선택 사항): 유효한 GLSL 셰이더 핸들을 제공하면 그리기 도중 해당 셰이더가 텍스처에 적용됩니다. 텍스처에 (`Screen('MakeTexture')`를 통해, 또는 어떤 이유로 PTB에 의해 자동으로) 이미 셰이더가 할당되어 있는 경우, 여기에 `'textureShader'`로 제공된 셰이더가 앞서 할당된 셰이더를 조용히 덮어씁니다. 이러한 방식의 셰이더 적용은 간단한 블러나 비디오 텍스처의 디인터레이싱(deinterlacing) 연산처럼 텍스처에 단순한 단일 패스(single-pass) 이미지 처리 연산을 적용하는 데 가장 유용합니다. 이 텍스처를 여러 번 사용할 의도가 있거나 다중 패스(multi-pass) 연산 같은 더 복잡한 이미지 처리가 필요하다면 `Screen('TransformTexture')` 명령을 사용하는 것이 더 좋습니다. 이 명령은 복잡한 연산을 적용할 수 있으며 더 유연합니다.

`'specialFlags'` 선택적 인자: 그리기에 영향을 미치는 몇 가지 특수 플래그를 전달할 수 있습니다. 플래그들은 `mor()`로 결합하여 함께 전달할 수 있습니다. `kPsychUseTextureMatrixForRotation` 값은 회전된 텍스처를 그릴 때 다른 동작 모드를 사용하며, 그려지는 `'dstRect'` 텍스처 사각형은 항상 정립 상태를 유지하되 마치 `'srcRect'` 사각형이 회전된 것처럼 회전된 위치에서 텍셀을 가져옵니다. `kPsychDontDoRotation` 값을 설정하면 회전 각도가 텍스처를 회전하는 데 사용되지 않습니다. 대신 바인딩된 텍스처 셰이더(있는 경우)로 전달되며, 셰이더는 `'rotationAngle'` 매개변수를 원하는 대로 자유롭게 해석할 수 있습니다(예: 사용자 정의 텍스처 회전 구현).

> [역주] 원문에 `"a bount texture shader"`(`bound`의 오타)와 `"is it wants"`(`as it wants`의 오타)가 있습니다.

`'auxParameters'` 선택적 인자: 최소 4개 성분이며 4의 배수 개수의 성분을 가진 벡터로 설정하면, 이 값들이 바인딩된 셰이더(있는 경우)에 `'auxParameter0....n'`으로 전달됩니다. 현재 구현은 그리기 호출당 최대 32개 값까지 지원합니다. 이는 절차적 텍스처(procedural textures)를 그릴 때 다른 매개변수 필드에 담을 수 있는 것보다 더 많은 추가 매개변수를 전달해 텍스처를 정의해야 하는 경우 가장 유용합니다. 자세한 정보는 `'help ProceduralShadingAPI'`를 참고하십시오.

동일한 온스크린 창 또는 오프스크린 창에 많은 텍스처를 그리고 싶다면 `Screen('DrawTextures')` 함수를 사용하십시오. 이 함수는 본 함수와 동일한 인자를 받지만 한 번의 호출로 많은 텍스처를 그리도록 최적화되어 있습니다.

### 관련 항목 (See also)

[MakeTexture](MakeTexture.md), [DrawTexture](DrawTexture.md), `DrawTextures`
