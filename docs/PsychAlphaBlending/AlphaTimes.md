# AlphaTimes

- **원문 URL**: https://psychtoolbox.org/docs/AlphaTimes
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, `Screen` 알파 블렌딩 방식의 원소별 곱셈 및 반올림, 스칼라/알파 평면 입력 조건, `see also`, 공식 소스 경로). 단, `alpha` 값의 정규화 범위(0–1 vs 0–255) 및 출력 자료형은 원문 미기재(`미확인`).

## 개요

`AlphaTimes`는 `Screen` 알파 블렌딩과 동일한 방식으로 이미지 행렬과 알파(`alpha`)를 원소별로 곱하고 반올림(pointwise multiply and round)해 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychAlphaBlending/AlphaTimes.m`)

```matlab
matProduct = AlphaTimes(mat1, alpha)
```

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `mat1` | 필수 | 알파 값을 곱할 대상 이미지 행렬 |
| 입력 | `alpha` | 필수 | 스칼라(scalar) 값 또는 알파 평면(alpha plane) 행렬. 알파 평면인 경우 `mat1`과 동일한 x, y 크기(차원)를 가져야 함 |
| 출력 | `matProduct` | - | 원소별 곱셈 후 반올림이 적용된 결과 이미지 행렬 |

## 원문 미확인 사항

- `alpha`가 0–1 범위인지 0–255 범위인지 여부 및 내부 스케일링 공식: `미확인`
- 입력 `mat1`의 다채널(RGB/RGBA) 처리 방식과 `matProduct`의 반환 자료형(`double` vs `uint8`): `미확인`

[역주] 원문 본문에는 `scalar`가 `scaler`로 오기되어 있고, 함수 시그니처의 인자명은 `mat1`이지만 본문 설명에서는 `mat`으로 표기되어 있습니다. 또한 `PsychAlphaBlending` 색인 페이지의 한 줄 설명에도 `Multiply`가 `Mulitply`로 오기되어 있습니다.

## 관련 함수

- `AlphaSum`, `PsychAlphaBlending`
