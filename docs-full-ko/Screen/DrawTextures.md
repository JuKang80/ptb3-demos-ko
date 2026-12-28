# Screen('DrawTextures') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-DrawTextures
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('DrawTextures') — 여러 텍스처를 한 번에 일괄 그리기](../../docs/Screen/DrawTextures.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('DrawTextures', windowPointer, texturePointer(s) [, sourceRect(s)] [, destinationRect(s)] [, rotationAngle(s)] [, filterMode(s)] [, globalAlpha(s)] [, modulateColor(s)] [, textureShader] [, specialFlags] [, auxParameters]);
```

여러 개의 텍스처를 한 번에 그립니다. 하나의 텍스처를 여러 위치에 그리거나, 서로 다른 여러 텍스처를 그릴 수 있습니다.

이 함수는 `Screen('DrawTexture')`와 동일한 매개변수를 받지만, 많은 텍스처를 그리는 데 최적화되어 있습니다. 각 인자는 생략하여 기본 설정을 사용하거나, 단일 값을 전달하여 그려지는 모든 항목에 일괄 적용하거나, 그려지는 각 항목별 개별 설정을 담은 벡터 또는 행렬로 전달할 수 있습니다. 여러 인자에 복수 설정을 전달하는 경우 모든 인자 간 항목 개수가 일치해야 합니다.

예시:

a) 하나의 텍스처를 서로 다른 위치에 서로 다른 방향으로 그리기: `texturePointer`에는 텍스처 핸들 1개를 전달하고, `'destinationRect'`에는 `n`개 위치의 대상 사각형을 지정하는 `4행 × n열` 행렬을 전달하며, `'rotationAngles'`에는 그려질 `n`개 텍스처 패치의 서로 다른 방향을 지정하는 `n`원소 벡터를 전달합니다.

b) `n`개의 텍스처를 `n`개의 서로 다른 위치에 그리기: a)와 동일하되, `n`개 위치에 `n`개 각도로 그려질 각 텍스처에 대응하는 `n`원소 벡터 `'texturePointers'`를 전달합니다.

### 관련 항목 (See also)

[MakeTexture](MakeTexture.md), [DrawTexture](DrawTexture.md), [DrawTextures](DrawTextures.md)
