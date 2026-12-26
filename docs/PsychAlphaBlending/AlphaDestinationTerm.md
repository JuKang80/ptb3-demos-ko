# AlphaDestinationTerm

- **원문 URL**: https://psychtoolbox.org/docs/AlphaDestinationTerm
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, OpenGL 알파 블렌딩의 대상(destination) 항 시뮬레이션, `sourceMatrix` 필요 이유, 64비트 배정밀도 연산과 OpenGL 렌더러 간 최대 1비트 정밀도 차이, `see also`, 공식 소스 경로). 단, 입력 행렬의 허용 차원·자료형·값 범위 및 지원하는 전체 팩터 문자열 목록은 원문 미기재(`미확인`).

## 개요

`AlphaDestinationTerm`은 OpenGL 알파 블렌딩 과정에서 대상(destination) 이미지 행렬에 알파 팩터를 곱하는 단계를 시뮬레이션하는 함수입니다. (공식 경로: `Psychtoolbox/PsychAlphaBlending/AlphaDestinationTerm.m`)

```matlab
newDestinationMat = AlphaDestinationTerm(destinationFactorStr, sourceMatrix, destinationMatrix)
```

- `'GL_ZERO'` 같은 OpenGL 블렌딩 팩터 규칙을 대상 이미지 행렬에 적용해, 대상 이미지 행렬과 선택된 알파 팩터의 원소별 곱(원문 표현: dot product)을 반환합니다.
- 대상 블렌딩 팩터 문자열이 소스 이미지에서 알파 값을 가져올 수도 있기 때문에(예: `GL_SRC_ALPHA`), 대상 항을 계산할 때도 소스 이미지 행렬을 함께 전달해야 합니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `destinationFactorStr` | 필수 | 적용할 OpenGL 대상 알파 블렌딩 팩터 문자열 (예: `'GL_ZERO'`) |
| 입력 | `sourceMatrix` | 필수 | 소스 이미지 행렬 (대상 팩터가 소스 알파 값을 참조하는 경우 필요) |
| 입력 | `destinationMatrix` | 필수 | 알파 팩터를 곱할 대상 이미지 행렬 |
| 출력 | `newDestinationMat` | - | 대상 이미지 행렬에 해당 알파 팩터를 적용한 결과 행렬 |

## 수치 정밀도 주의사항

- `AlphaDestinationTerm`은 **배정밀도(double-precision, 64-bit) 부동소수점**으로 계산합니다.
- 반면 실제 OpenGL 렌더러의 내부 연산 정밀도는 규격상 명시되어 있지 않으며, OpenGL은 알파 값이 `0`과 `1`(`Screen` 기준 `255`)일 때만 완벽한 정밀도를 보장합니다.
- `AlphaDestinationTerm`과 실제 OpenGL 렌더러 결과를 비교하면, OpenGL의 알파 곱셈 과정에서는 **최대 1비트(one bit)의 정밀도 손실**이 발생할 수 있습니다.

## 원문 미확인 사항

- `sourceMatrix`·`destinationMatrix`의 허용 채널 구성(RGBA 여부), 자료형 및 값 범위: `미확인`
- 지원하는 `destinationFactorStr` 전체 목록 및 미지원 문자열 입력 시 오류 처리: `미확인`

[역주] 원문에는 `simuluates`, `multplying`, `returing`, `arithmatitic`, `multiplicaion` 등 철자 오타가 포함되어 있습니다. 또한 함수 시그니처는 `destinationFactorStr`, `sourceMatrix`, `destinationMatrix`이지만, 본문에서는 `AlphaSourceTerm` 문구를 수정하는 과정에서 남은 것으로 보이는 `OpenGL source factor rule`, `'sourceFactor'`, `sourceMat`, `destinationMat` 표기가 혼용되어 있습니다.

## 관련 함수

- `AlphaSourceTerm`, `PsychAlphaBlending`
