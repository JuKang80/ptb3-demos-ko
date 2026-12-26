# CombVec

- **원문 URL**: https://psychtoolbox.org/docs/CombVec
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 입력 열 벡터 행렬들의 모든 조합 생성 규칙, 공식 예제, `PsychProbability` 색인 페이지의 `RandDim` 결합 요인설계 활용 패턴, 공식 소스 경로). 단, 셀 배열이나 빈 행렬 입력 및 단일 인자 호출 시 동작은 원문 미기재(`미확인`).

## 개요

`CombVec`은 임의 개수의 입력 행렬(열 벡터들의 집합)을 받아, 각 입력에서 하나씩 열 벡터를 골라 이어 붙인 **모든 가능한 조합(Cartesian product)** 행렬을 생성하는 함수입니다. (공식 경로: `Psychtoolbox/PsychProbability/CombVec.m`)

```matlab
result = CombVec(A1, A2, ...)
```

## 입력 인자 및 반환값

| 구분 | 이름 | 설명 |
|---|---|---|
| 입력 | `A1, A2, ...` | 각각 `N1`, `N2`, ...개의 열 벡터(column vectors)로 구성된 임의 개수의 행렬 |
| 출력 | 반환 행렬 | 총 `N1 * N2 * ...`개의 열 벡터로 이루어진 행렬. 각 열은 `A1`의 열 벡터 아래에 `A2` 등의 열 벡터를 모든 조합대로 이어 붙여 구성됨 |

## 사용 예제

```matlab
a1 = [1 2];
a2 = [3 4; 3 4];
a3 = CombVec(a1, a2)
% a3 =
%     1     2     1     2
%     3     3     4     4
%     3     3     4     4
```

- **[역주]** 공식 웹 문서 예제 본문에는 `a3 = [CombVec](CombVec)(a1,a2)`처럼 마크다운 링크 문법이 변환되지 않은 원문 표기가 남아 있으나, 실제 MATLAB 호출식은 `a3 = CombVec(a1, a2)`입니다.

### `RandDim`과 결합한 요인설계 시행표 생성 참고

공식 `PsychProbability` 색인 페이지(`https://psychtoolbox.org/docs/PsychProbability`)는 `CombVec`과 `RandDim`을 함께 사용해 요인설계(factorial design)의 전체 시행을 만든 뒤 열 방향(차원 `2`)으로 무작위화하는 패턴을 안내합니다.

```matlab
cond_a = [1 2]; cond_b = [120 180]; ntrial = 2;
trial = CombVec(cond_a, cond_b);
trial = repmat(trial, 1, ntrial);
trial(end+1, :) = 1:size(trial, 2);
trial = RandDim(trial, 2);
```

## 원문 미확인 사항

- 입력이 1개뿐이거나 0개일 때, 또는 셀 배열·문자열·빈 행렬을 전달했을 때의 동작: `미확인`
- 입력 행렬 자료형이 서로 다를 때(예: `double`과 `single`·정수형 혼용)의 형변환 규칙: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음 (공식 `PsychProbability` 색인 페이지에서 `RandDim`과 함께 활용 예시 제시)
