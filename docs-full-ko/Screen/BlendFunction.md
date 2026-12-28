# Screen('BlendFunction') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-BlendFunction
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('BlendFunction') — 알파 블렌딩과 색상 쓰기 마스크 설정](../../docs/Screen/BlendFunction.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[sourceFactorOld, destinationFactorOld, colorMaskOld]=Screen('BlendFunction', windowIndex, [sourceFactorNew], [destinationFactorNew], [colorMaskNew]);
```

창 `'windowIndex'`의 현재 알파 블렌딩(alpha-blending) 모드와 색상 버퍼 쓰기 마스크(color buffer writemask)를 반환하거나 설정합니다.

알파 블렌딩은 창에 이미 들어 있는 픽셀의 색상 값과 그리기 명령에서 오는 새 색상 값을 결합하는 방식입니다. 알파 블렌딩은 기본적으로 비활성화되어 있습니다. 창의 어떤 픽셀 위치 `(x,y)` 위에 새로운 소스(source) 색상 값 `[Rs Gs Bs As]`를 덮어 그리면, 해당 창 위치에는 그 색상 값이 그대로 할당됩니다: `I(x,y) = [Rs Gs Bs As]`. 그러나 OpenGL은 이러한 새 색상 값을 해당 위치에 이전에 저장되어 있던 색상 값과 결합하는 것도 허용합니다. 이전 값은 대상(destination) 색상 `[Rd Gd Bd Ad]`라고 부릅니다. 이전 대상 색상과 새 소스 색상을 결합해 새로운 대상 색상을 만드는 방식을 알파 블렌딩이라고 합니다. 수식으로 표현하면 다음과 같습니다.

위치 `(x,y)`의 새 색상은 `[Rn Gn Bn An] = blendequation([Rs Gs Bs As], [Rd Gd Bd Ad]);`입니다.

여기서 `blendequation`은 새 색상 값 `[Rs Gs Bs As]`와 이전 색상 값 `[Rd Gd Bd Ad]`를 어떻게 결합할지를 기술하는 함수입니다. `'sourceFactorNew'` 및 `'destinationFactorNew'` 인자를 선택하여 미리 정의된 블렌드 방정식 집합 중 원하는 `'blendequation'`을 고를 수 있습니다. 선택 가능한 블렌드 인수(blend factors)는 `help PsychAlphaBlending`과 해당 폴더 내 함수들의 도움말을 참고하십시오. 기본 설정인 `GL_ONE`, `GL_ZERO`는 블렌딩을 비활성화합니다.

가장 흔히 사용하는 알파 블렌딩 인수는 `sourceFactorNew = GL_SRC_ALPHA`와 `destinationFactorNew = GL_ONE_MINUS_SRC_ALPHA`입니다. 이 설정은 `Screen('DrawLines')`, `Screen('DrawDots')`의 올바른 안티앨리어싱(스무딩)과 `Screen('DrawTexture')` 명령을 사용한 마스크 자극 그리기에 필요합니다. 알파 블렌딩의 몇 가지 응용 예제는 `DotDemo`, `LinesDemo`, `AlphaImageDemo`, `GazeContingentDemo`를 참고하십시오.

이 함수는 창의 색상 쓰기 마스크(color write mask)를 반환하고 설정하는 기능도 제공합니다. 하나 이상의 색상 채널에 대한 쓰기를 비활성화하여 Psychtoolbox가 해당 채널에 그리거나 내용을 변경하지 못하도록 막을 수 있습니다. 이를 통해 예를 들어 빨강 채널에만 영향을 주고 파랑, 초록 또는 알파 채널에는 영향을 주지 않는 그리기 명령을 수행할 수 있습니다. 대상 채널은 `'colorMaskNew'` 벡터를 지정해 선택합니다. 첫 번째 원소는 빨강 색상 채널에 쓰기를 허용할지(`0`보다 큰 값) 금지할지(`0`)를 선택합니다. 두 번째 원소는 초록 채널의 상태, 세 번째 원소는 파랑 채널의 상태, 네 번째 원소는 알파 채널의 상태를 선택합니다. 예를 들어 `colorMaskNew`를 `[1 1 0 0]`으로 설정하면 빨강과 초록 채널의 갱신은 허용되지만 파랑과 알파 채널은 갱신되지 않습니다. `[0 1 0 1]`로 설정하면 초록과 알파 채널의 갱신은 허용되지만 빨강과 파랑 채널은 갱신되지 않는 식입니다. 기본 쓰기 마스크는 `'모두 활성화(all enabled)'`, 즉 `[1 1 1 1]`입니다.

알파 블렌딩과 색상 쓰기 마스크 설정은 창 단위로 적용됩니다. 즉 각 온스크린 창, 오프스크린 창 또는 텍스처마다 개별적으로 설정할 수 있습니다.

### 관련 항목 (See also)

`DrawDots`, [DrawLines](DrawLines.md), [DrawTexture](DrawTexture.md)
