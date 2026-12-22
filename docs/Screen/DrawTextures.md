# Screen('DrawTextures')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-DrawTextures
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('DrawTextures')` 문서 전체 요약·재구성 (다중 **텍스처** 일괄 그리기, `Screen('DrawTexture')`와 동일한 인자 체계, 생략/단일/배열 지정 규칙 및 개수 일치 조건, 대표 사용 예시 2종). 단, 개별 선택 인자의 구체적 기본값·허용 범위 및 `textureShader`·`specialFlags`·`auxParameters`의 배열 지원 여부는 본 원문 미기재(`미확인`).

## 개요

`Screen('DrawTextures')`는 하나의 **텍스처**를 여러 위치에 그리거나, 서로 다른 여러 **텍스처**를 한꺼번에 그릴 수 있도록 최적화된 함수입니다. `Screen('DrawTexture')`와 동일한 인자 체계를 받습니다.

```matlab
Screen('DrawTextures', windowPointer, texturePointer(s) [, sourceRect(s)] [, destinationRect(s)] [, rotationAngle(s)] [, filterMode(s)] [, globalAlpha(s)] [, modulateColor(s)] [, textureShader] [, specialFlags] [, auxParameters]);
```

## 인자 전달 규칙

각 선택 인자는 다음 세 가지 방식 중 하나로 전달할 수 있습니다.

1. **생략**: 해당 인자의 기본 설정(default setting)이 적용됩니다.
2. **단일 값 전달**: 그려지는 모든 항목에 동일한 설정을 일괄 적용합니다.
3. **벡터 또는 행렬 전달**: 원문 그대로 그려지는 각 항목마다 개별 설정을 지정합니다(`"a vector or matrix with a individual setting for each drawn item"`).
   - **[역주]** 원문에 부정관사 `"a individual"`이 쓰였으나 문법적으로는 `"an individual"`이 맞습니다.

- **개수 일치 조건**: 여러 인자에 복수 설정(벡터/행렬)을 전달하는 경우, 항목 수(`n`)는 모든 복수 인자 간에 서로 일치해야 합니다.
- 참고: 시그니처에 포함된 `textureShader`(텍스처 **셰이더**), `specialFlags`, `auxParameters` 등 각 인자의 세부 의미와 기본값은 본 페이지에 따로 나열되지 않고 `Screen('DrawTexture')`와 동일하다고만 안내되어 있습니다.

## 사용 예시 (원문 요약)

- **예시 a) 하나의 텍스처를 `n`개 위치에 서로 다른 각도로 그리기**:
  - `texturePointer`에는 텍스처 핸들 1개만 전달합니다.
  - 원문 그대로 `'destinationRect'`에는 `n`개 대상 사각형을 담은 `4행 × n열` 행렬(`"a 4 row by n columns matrix"`), `'rotationAngles'`에는 `n`개 방향을 담은 `n`원소 벡터(`"a n component vector"`)를 전달합니다.
- **예시 b) `n`개의 텍스처를 `n`개 위치에 그리기**:
  - 예시 a)와 같되, 원문 그대로 `'texturePointers'`에 `n`원소 벡터(`"a n component vector"`)를 전달해 각 텍스처가 `n`개 위치와 `n`개 각도에 하나씩 대응해 그려지도록 합니다.
  - **[역주]** 예시 설명에 다음 표기 오류가 있습니다: (1) `"a n component vector"`가 두 차례 등장하는데 문법상 `"an n-component vector"`가 맞습니다. (2) `"a 4 row by n columns matrix"`에서 단수 `"row"`와 복수 `"columns"`가 혼용되었습니다. (3) 시그니처의 `texturePointer(s)`·`destinationRect(s)`·`rotationAngle(s)`와 달리 예시에서는 `'destinationRect'`(단수)와 `'rotationAngles'`·`'texturePointers'`(복수)가 혼용되어 표기되었습니다.

## 원문 미확인 사항

- `sourceRect(s)`, `destinationRect(s)`, `rotationAngle(s)`, `filterMode(s)`, `globalAlpha(s)`, `modulateColor(s)`, `textureShader`, `specialFlags`, `auxParameters` 각각의 구체적 기본값과 허용 범위(본 원문 미기재, `Screen('DrawTexture')` 참조): `미확인`
- 시그니처에 `(s)` 표기가 없는 `textureShader`, `specialFlags`, `auxParameters`에 항목별 배열 전달이 가능한지 여부: `미확인`
- `modulateColor(s)` 및 `auxParameters`의 행·열 차원 규격: `미확인`

## 관련 함수

- `MakeTexture`, `DrawTexture`, `DrawTextures`
  - **[역주]** 공식 원문 `See also` 목록에 자기 자신인 `DrawTextures`가 함께 기재되어 있습니다.
