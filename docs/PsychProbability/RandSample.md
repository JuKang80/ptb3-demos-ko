# RandSample

- **원문 URL**: https://psychtoolbox.org/docs/PsychProbability (색인 항목 기준; 링크된 단독 페이지 `https://psychtoolbox.org/docs/RandSample`은 2026-12-26 확인 시 **HTTP 404**이며, 실제 배포 함수 공식 단독 문서는 https://psychtoolbox.org/docs/PsychRandSample 에서 HTTP 200으로 제공됨)
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (`PsychProbability` 색인 페이지의 `RandSample` 항목 설명, `/docs/RandSample` 404 확인 사실, 및 실제 대응 배포 파일 `Psychtoolbox/PsychProbability/PsychRandSample.m`의 공식 단독 문서 `/docs/PsychRandSample` 전체 요약). 단, 구명칭 `RandSample` 자체의 별도 호환 래퍼 존재 여부 및 복원/비복원 추출 명시 규칙은 원문 미기재(`미확인`).

## 개요

`RandSample`은 공식 `PsychProbability` 색인 페이지에서 **"목록에서 무작위 표본을 추출하는 함수(Get a random sample from a list)"**로 안내되는 항목이며, 실제 공식 단독 문서는 **`PsychRandSample`**(`https://psychtoolbox.org/docs/PsychRandSample`, 공식 경로: `Psychtoolbox/PsychProbability/PsychRandSample.m`)으로 제공됩니다.

- **[역주]** `https://psychtoolbox.org/docs/PsychProbability` 색인과 `Randi`·`Sample`·`Shuffle` 문서에는 `RandSample` 링크가 남아 있으나, `https://psychtoolbox.org/docs/RandSample`은 2026-12-26 라이브 조회 시 **HTTP 404**를 반환합니다. 실제 Psychtoolbox-3 `PsychProbability` 폴더에 수록되어 HTTP 200 공식 문서가 존재하는 대응 함수는 `PsychRandSample`입니다.

## 대응 공식 문서 요약 (`PsychRandSample`)

```matlab
x = PsychRandSample(list, [dims])
```

- 목록 `list`에서 무작위 표본을 추출해 반환합니다.
- 선택적인 두 번째 인자 `dims`를 지정하면 크기 `dims`의 **독립 표본 배열**을 생성해 반환합니다.
- 유계 가우시안 분포(bounded Gaussian distribution)에서 시각 노이즈(visual noise) 같은 표본을 빠르게 생성하는 용도로도 활용할 수 있다고 설명합니다.

### 입력 인자 및 제약

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `list` | 필수 | 표본을 뽑을 원본 목록. `double`, `char`, `cell`, `struct` 배열을 지원하지만 **반드시 벡터(`1 x n` 또는 `n x 1`)**여야 함 |
| 입력 | `dims` | 선택 | 반환할 독립 표본 배열의 크기 벡터 (생략 시 단일 표본) |
| 출력 | `x` | - | `list`에서 추출된 무작위 표본 또는 `dims` 크기의 표본 배열 |

- 원문은 향후 `m x n` 행렬을 받아 다른 MATLAB 함수처럼 열 단위로 처리하는 확장을 고려할 수 있다고 덧붙입니다.

### 사용 예제 (`PsychRandSample`)

```matlab
% 목록 -1:1에서 독립 표본으로 이루어진 10x10 배열 생성
x = PsychRandSample(-1:1, [10, 10]);
```

## 원문 미확인 사항

- `https://psychtoolbox.org/docs/RandSample` 단독 문서의 과거 원문 내용 및 현재 Psychtoolbox 배포판에서 `RandSample` 이름으로 호출 가능한지 여부: `미확인` (웹 페이지는 2026-12-26 기준 HTTP 404)
- `dims`에 스칼라 1개만 전달했을 때 `1 x dims`인지 `dims x dims`인지 여부 및 빈 `list` 입력 시 오류 처리: `미확인`

## 관련 함수

- `rand`, `randn`, `Randi`, `Sample`, `Shuffle` (`PsychRandSample` 공식 문서의 `Also see` 기준)
