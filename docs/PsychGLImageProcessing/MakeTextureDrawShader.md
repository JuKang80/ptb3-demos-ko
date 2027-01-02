# MakeTextureDrawShader — DrawTexture용 특수 알파·오프셋 텍스처 셰이더 생성

> 📘 원문 번역본: [MakeTextureDrawShader — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/MakeTextureDrawShader.md)

`Screen('MakeTexture')` 또는 `Screen('DrawTexture(s)')`에 연결해 RGB 색상만 독립적으로 스크롤·이동하면서 알파 마스크를 고정하거나 프리멀티플라이드 알파를 적용하는 GLSL 셰이더를 생성합니다.

## 자주 쓰는 예시

```matlab
glsl = MakeTextureDrawShader(win, 'SeparateAlphaChannel', [0 0 0 0]);
% auxParameters = [dx, dy, dx2, dy2]로 알파 마스크는 고정하고 RGB만 이동
Screen('DrawTexture', win, tex, srcRect, dstRect, angle, [], [], [], glsl, [], [dx, dy, 0, 0]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 셰이더가 속할 온스크린 창 핸들 | 생략 불가 |
| `shadertype` | `'SeparateAlphaChannel'`(RGB만 오프셋 이동, 알파는 `srcRect` 고정) 또는 `'PremultipliedAlphaChannel'`(동일 이동 후 RGB에 알파를 미리 곱해 출력) | 생략 불가 |
| `backgroundColorOffset` | 최종 출력 RGBA 색상에 더할 오프셋 색상 | `[0 0 0 0]` |

반환값 `glsl`은 `Screen('MakeTexture', ..., textureShader)`로 텍스처에 영구 부착하거나 `Screen('DrawTexture(s)', ..., textureShader)`로 그리기마다 적용할 수 있는 셰이더 핸들입니다.

## 주의할 점

- `'SeparateAlphaChannel'` 사용 시 `DrawTexture`의 `auxParameters`에 `[dx, dy, dx2, dy2]`를 전달합니다. `(dx, dy)`는 일반 이동 오프셋, `(dx2, dy2)`는 회전 적용 전 색상 채널에만 적용되는 추가 오프셋입니다.
- `'PremultipliedAlphaChannel'`은 알파 값을 프레임버퍼 알파 채널에 기록하지 않고, 출력 전에 RGB 픽셀에 미리 곱합니다.
- 배경 마스킹이나 4채널 가중 합산 같은 단일 패스 처리는 [CreateSinglePassImageProcessingShader](CreateSinglePassImageProcessingShader.md)를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/MakeTextureDrawShader](https://psychtoolbox.org/docs/MakeTextureDrawShader) · 확인: 2026-12-26 · 관련: [CreateSinglePassImageProcessingShader](CreateSinglePassImageProcessingShader.md), [DrawTexture](../Screen/DrawTexture.md), [MakeTexture](../Screen/MakeTexture.md)</sub>
