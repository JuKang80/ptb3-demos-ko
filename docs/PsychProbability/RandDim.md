# RandDim

- **원문 URL**: https://psychtoolbox.org/docs/RandDim
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 임의 차원 배열에서 지정한 차원 축을 따라 무작위화하는 기능, 작성 이력, `PsychProbability` 색인 페이지의 `CombVec` 결합 활용 패턴, 공식 소스 경로). 단, `dim` 생략 가능 여부, `dim`이 입력 배열 차원 수를 초과하거나 벡터로 전달될 때의 처리 및 셀/구조체 배열 지원 여부는 원문 미기재(`미확인`).

## 개요

`RandDim`은 임의 개수의 차원을 가진 입력 배열 `in`에서 **지정한 차원(`dim`)을 따라 원소 순서를 무작위로 섞는** 함수입니다. (공식 경로: `Psychtoolbox/PsychProbability/RandDim.m`)

```matlab
mat = RandDim(in, dim)
```

- 입력 `in`은 2차원 행렬뿐 아니라 임의의 고차원 배열도 지원합니다.
- 참고: 공식 `PsychProbability` 색인 페이지(`https://psychtoolbox.org/docs/PsychProbability`)는 `CombVec`으로 요인설계 시행표를 만든 뒤 `RandDim(trial, 2)`로 열(시행) 순서를 섞는 패턴을 안내하며, `Shuffle` 공식 문서에서도 `Shuffle(x, [1, 3])`이 `RandDim(x, 2)`와 동일함을 예시로 언급합니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 설명 |
|---|---|---|
| 입력 | `in` | 무작위화할 입력 행렬 또는 다차원 배열 |
| 입력 | `dim` | 순서를 무작위로 섞을 대상 차원 번호 |
| 출력 | `mat` | `dim` 차원을 따라 무작위로 재배열된 결과 배열 |

## 변경 이력

- `2008` 최초 작성(`DN`)

## 원문 미확인 사항

- `dim`을 생략했을 때의 기본값 유무 및 `dim > ndims(in)`·비양수·벡터 `dim` 입력 시의 동작: `미확인`
- 수치 배열 외 셀 배열·구조체·문자열 배열 지원 여부와 셔플 인덱스 반환 지원 여부: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음 (공식 `PsychProbability` 색인 페이지에서 `CombVec`, `Shuffle` 문서에서 `Shuffle`과 함께 언급)
