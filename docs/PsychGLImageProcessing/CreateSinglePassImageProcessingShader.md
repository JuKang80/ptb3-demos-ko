# CreateSinglePassImageProcessingShader — DrawTexture용 단일 패스 이미지 처리 셰이더 생성

> 📘 원문 번역본: [CreateSinglePassImageProcessingShader — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/CreateSinglePassImageProcessingShader.md)

`Screen('DrawTexture')`에 바로 연결해 배경색 마스킹이나 4채널 가중 합산 같은 단일 패스 이미지 처리를 수행하는 GLSL 셰이더를 생성합니다.

## 자주 쓰는 예시

```matlab
% 1) 배경색 제거 셰이더 생성
shaderMask = CreateSinglePassImageProcessingShader(win, 'BackgroundMaskOut', [0 0 0], 0.01);
% 2) 4개 채널(RGBA) 가중 합산 셰이더 생성 (가중치는 DrawTexture의 modulateColor로 전달)
shaderSum = CreateSinglePassImageProcessingShader(win, 'WeightedColorComponentSum');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 셰이더를 연결할 온스크린 창 핸들 | 생략 불가 |
| `shaderType` | 셰이더 유형 (`'BackgroundMaskOut'` 또는 `'WeightedColorComponentSum'`) | 생략 불가 |
| `varargin` | 유형별 추가 인자 (`'BackgroundMaskOut'`의 경우 `backgroundColor` `[R G B]` 및 선택 `tolerance`, 기본 `0.001`) | 유형별 기본값 |

반환값 `[shader, varargout]`는 `Screen('DrawTexture')`나 `Screen('MakeTexture')`의 `textureShader` 인자에 전달하는 셰이더 핸들과 추가 속성입니다.

## 주의할 점

- `'BackgroundMaskOut'`은 3D 색상 공간에서 `backgroundColor`와 유클리드 거리 `tolerance`(기본 `0.001`, 8비트에서는 완전 일치) 이내인 픽셀을 제거해 마스킹합니다.
- `'WeightedColorComponentSum'`은 텍스처의 R·G·B·A 4개 채널에 `Screen('DrawTexture')`의 `modulateColor` 4성분을 각각 곱해 더한 스칼라 값을 출력 4채널 모두에 기록합니다. 최대 4개의 흑백 이미지나 알파 마스크를 한 텍스처에 담아 실시간 선형 합성·모핑할 때 유용합니다.
- `'WeightedColorComponentSum'` 결과를 RGB나 알파 등 특정 출력 채널에만 기록하려면 [BlendFunction](../Screen/BlendFunction.md)의 `colorMaskNew`를 함께 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/CreateSinglePassImageProcessingShader](https://psychtoolbox.org/docs/CreateSinglePassImageProcessingShader) · 확인: 2026-12-26 · 관련: [MakeTextureDrawShader](MakeTextureDrawShader.md), [DrawTexture](../Screen/DrawTexture.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
