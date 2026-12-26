# AlphaSourceTerm

- **원문 URL**: https://psychtoolbox.org/docs/AlphaSourceTerm
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, OpenGL 알파 블렌딩의 소스(source) 항 시뮬레이션, `destinationMat` 필요 이유, 64비트 배정밀도 연산과 OpenGL 렌더러 간 최대 1비트 정밀도 차이, `see also`, 공식 소스 경로). 단, 입력 행렬의 허용 차원·자료형·값 범위 및 지원하는 전체 팩터 문자열 목록은 원문 미기재(`미확인`).

## 개요

`AlphaSourceTerm`은 OpenGL 알파 블렌딩 과정에서 소스(source) 이미지 행렬에 알파 팩터를 곱하는 단계를 시뮬레이션하는 함수입니다. (공식 경로: `Psychtoolbox/PsychAlphaBlending/AlphaSourceTerm.m`)

```matlab
newSourceMat = AlphaSourceTerm(sourceFactorStr, sourceMat, destinationMat)
```

- `'GL_ZERO'` 같은 OpenGL 소스 팩터 규칙을 `sourceMat`에 적용해, `sourceMat`과 `sourceFactorStr`로 선택된 알파 팩터의 원소별 곱(원문 표현: dot product)을 반환합니다.
- 소스 블렌딩 팩터 문자열이 대상(destination) 이미지의 알파 값을 참조할 수 있으므로(예: `GL_DST_ALPHA`), 소스 항을 계산할 때도 대상 이미지 행렬 `destinationMat`을 함께 전달해야 합니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `sourceFactorStr` | 필수 | 적용할 OpenGL 소스 알파 블렌딩 팩터 문자열 (예: `'GL_ZERO'`) |
| 입력 | `sourceMat` | 필수 | 알파 팩터를 곱할 소스 이미지 행렬 |
| 입력 | `destinationMat` | 필수 | 대상 이미지 행렬 (소스 팩터가 대상 알파 값을 참조하는 경우 필요) |
| 출력 | `newSourceMat` | - | 소스 이미지 행렬에 해당 알파 팩터를 적용한 결과 행렬 |

## 수치 정밀도 주의사항

- `AlphaSourceTerm`은 **배정밀도(double-precision, 64-bit) 부동소수점**으로 계산합니다.
- 실제 OpenGL 렌더러의 내부 연산 정밀도는 규격에 고정되어 있지 않으며, 알파 값이 `0`과 `1`(`Screen` 기준 `255`)일 때만 완벽한 정밀도가 보장됩니다.
- `AlphaSourceTerm` 결과를 OpenGL 렌더러와 비교하면, OpenGL의 알파 곱셈에서는 **최대 1비트(one bit)의 정밀도 손실**이 생길 수 있습니다.

## 원문 미확인 사항

- `sourceMat`·`destinationMat`의 허용 채널 구성(RGBA 여부), 자료형 및 값 범위: `미확인`
- 지원하는 `sourceFactorStr` 전체 목록 및 미지원 문자열 입력 시 오류 처리: `미확인`

[역주] 원문에는 `simuluates`, `multplying`, `returing`, `arithmatitic`, `multiplicaion` 등 철자 오타가 포함되어 있습니다. 또한 원문 `see also`에는 `AlphaDestinationProduct`라고 기재되어 있으나, 실제 `PsychAlphaBlending` 폴더의 대응 함수명은 `AlphaDestinationTerm`입니다.

## 관련 함수

- `AlphaDestinationTerm`, `PsychAlphaBlending`
