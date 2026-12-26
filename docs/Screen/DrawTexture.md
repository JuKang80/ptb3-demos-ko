# Screen('DrawTexture')

> 📘 원문 번역본: [Screen('DrawTexture') — 원문 충실 번역](../../docs-full-ko/Screen/DrawTexture.md)

- **원문 URL**: https://psychtoolbox.org/docs/Screen-DrawTexture
- **확인 날짜**: 2026-12-22
- **번역 범위**: 공식 `Screen('DrawTexture')` 문서 전체 요약·재구성 (영역·회전·필터링·밉맵 블러·전역 알파·색상 변조·셰이더·특수 플래그·보조 파라미터·`DrawTextures` 안내). 단, `sourceRect`/`destinationRect` 좌표 형식과 `rotationAngle` 회전 방향은 원문 미명시(`미확인`).

## 개요

`Screen('DrawTexture')`는 `texturePointer`로 지정한 **텍스처**를 대상 창 `windowPointer`에 그립니다.

```matlab
Screen('DrawTexture', windowPointer, texturePointer ...
    [,sourceRect] [,destinationRect] [,rotationAngle] [, filterMode] ...
    [, globalAlpha] [, modulateColor] [, textureShader] ...
    [, specialFlags] [, auxParameters]);
```

- 원문 그대로: `the the OS X Psychtoolbox`에서는 애니메이션 중 빠른 이미지 그리기를 위해 텍스처가 오프스크린 창을 대체합니다.
- **[역주]** 원문에 `"the the"` 중복 오타가 있으며 구버전 표현인 `"OS X Psychtoolbox"`가 남아 있으나, 텍스처 기반 고속 렌더링은 현재 모든 OS의 OpenGL 기반 PTB-3에 공통으로 적용됩니다.

## 위치·크기·회전 인자

- **`sourceRect`**: 텍스처에서 잘라 그릴 직사각형 부분 영역 (기본값: 텍스처 전체).
- **`destinationRect`**: 창에서 텍스처를 그릴 직사각형 영역 (원문 그대로: 화면 중앙에 배치되는 것이 `defaultsto` 기본값).
  - **[역주]** 원문에 `"defaultsto"`(`defaults to` 띄어쓰기 누락)가 있습니다.
- **`rotationAngle`**: 텍스처 회전 각도(도, degree 단위; 기본값 `0`도 = 정립).

## 필터링 및 밉맵 블러 (`filterMode`)

`sourceRect`와 `destinationRect`의 크기가 다르거나(확대·축소) `sourceRect`가 소수 픽셀 좌표를 포함할 때 픽셀 색상을 계산하는 방식을 정합니다.

| `filterMode` | 동작 |
|---|---|
| `0` | 최근접 이웃(nearest neighbour) 필터링 |
| `1` (**기본값**) | 이중선형(bilinear) 필터링 |
| `2` | 가장 가까운 밉맵(mipmap) 레벨에서 이중선형 필터링 |
| `3` | 밉맵 레벨 간 삼중선형(trilinear) 필터링 |
| `4` | 가장 가까운 밉맵 레벨에서 최근접 이웃 필터링 |
| `5` | 최근접 이웃 필터링 + 밉맵 레벨 간 선형 보간 |
| 음수 (`-1`, `-2`, `-3`, ...) | `GL_TEXTURE_2D` 밉맵 해상도 피라미드의 특정 계층을 직접 선택해 고속 블러/저역통과(low-pass) 이미지 출력 (`-1` 최고 해상도, `-2` 1/2 해상도, `-3` 1/4 해상도 — 각 계층은 직전 계층의 절반 해상도) |

- 원문 그대로: 밉맵 필터링은 `GL_TEXTURE_2D` 텍스처에서만 지원되며, 원문은 아래(`below`)의 `'specialFlags'` 플래그 `1` 설명을 참고하라고 안내합니다. 또한 음수 모드에서 각 계층이 `preceeding` 계층의 절반 해상도라고 설명합니다.
- **[역주]** (1) `GL_TEXTURE_2D` 텍스처 생성을 지정하는 `specialFlags == 1` 설명은 `Screen('DrawTexture')` 문서 아래쪽이 아니라 **`Screen('MakeTexture')` 문서**에 있습니다. (2) 원문에 `"preceeding"`(`preceding`의 오타)이 있습니다.
- 음수 `filterMode`는 시선 연동(gaze-contingent) 디스플레이 등에 매우 빠르지만, 다운샘플링 필터(대개 박스 필터)는 그래픽 카드마다 다릅니다. 수학적으로 엄밀한 필터가 필요하면 성능 비용을 감수하고 직접 작성한 GLSL **셰이더**를 사용해야 합니다.

## 투명도·색상 변조 (`globalAlpha`, `modulateColor`)

- **`globalAlpha`**: 텍스처 전체에 적용되는 전역 알파 투명도. 범위는 `0`(완전 투명) ~ `1`(완전 불투명), 기본값은 `1`입니다. 텍스처 자체 알파 채널과 함께 사용하면 두 값의 곱이 최종 알파가 됩니다.
- **`modulateColor`**: 지정하면 `globalAlpha`를 **무시하고 덮어씁니다**. 텍스처 전체의 각 색상 채널에 곱셈 변조를 적용합니다.
  - 원문 예시: `modulateColor = [128 255 0]`이면 초록·알파 채널은 그대로 두고 파랑 채널은 `0`으로 만들며, 빨강 채널은 각 텍셀에 `128/255`를 곱해 강도를 `50%`로 낮춥니다.
  - 활용 팁: 흰색 휘도 텍스처(필요시 알파 채널 포함)를 만든 뒤 `modulateColor`로 원하는 색과 전역 알파를 지정하면 임의의 복잡한 도형을 원하는 색으로 쉽게 그릴 수 있습니다.

## 셰이더·특수 플래그·보조 파라미터

- **`textureShader`**: 유효한 GLSL **셰이더** 핸들을 전달하면 그리기 시 적용됩니다. `Screen('MakeTexture')`나 PTB에 의해 이미 할당된 셰이더가 있더라도 경고 없이 조용히 덮어씁니다. 단순 단일 패스 영상 처리(블러, 비디오 디인터레이싱 등)에 적합하며, 반복 사용이나 다중 패스 등 복잡한 처리에는 `Screen('TransformTexture')`를 권장합니다.
- **`specialFlags`**: `mor()`로 결합해 전달하는 그리기 특수 플래그입니다.
  - `kPsychUseTextureMatrixForRotation`: 그려지는 `dstRect` 사각형은 정립 상태를 유지하고, `srcRect`가 회전한 것처럼 텍셀을 회전 위치에서 샘플링합니다.
  - `kPsychDontDoRotation`: `rotationAngle`로 텍스처를 회전하지 않고, 원문 그대로 `bount` 텍스처 셰이더(있을 경우)에 전달해 셰이더가 `'rotationAngle'` 파라미터를 `is it wants` 방식으로 자유롭게 해석(예: 사용자 정의 회전)하도록 합니다.
  - **[역주]** 원문에 `"bount"`(`bound`의 오타)와 `"is it wants"`(`as it wants`의 오타)가 있습니다.
- **`auxParameters`**: 최소 **4개** 성분이며 **4의 배수** 길이를 갖는 벡터로, 바인딩된 셰이더에 `auxParameter0...n`으로 전달됩니다. 현재 구현은 호출당 **최대 32개** 값까지 지원합니다. 절차적 텍스처에 추가 파라미터를 넘길 때 사용하며, 자세한 내용은 `help ProceduralShadingAPI`를 참고합니다.

## 다중 텍스처 최적화

같은 온스크린 창이나 오프스크린 창에 여러 텍스처를 그려야 할 때는 동일한 인자 구성을 지원하면서 한 번의 호출로 대량 그리기에 최적화된 `Screen('DrawTextures')`를 사용합니다.

## 원문 미확인 사항

- `sourceRect`·`destinationRect`의 좌표 배열 순서(`[left top right bottom]`)와 좌표 기준점: `미확인`
- `rotationAngle`의 회전 방향(시계/반시계): `미확인`
- `Screen('ColorRange')`로 정규화(`0~1`) 모드 사용 시 `modulateColor` 입력 스케일: `미확인`

## 관련 함수

- `Screen('MakeTexture')`, `Screen('DrawTexture')`, `Screen('DrawTextures')`
