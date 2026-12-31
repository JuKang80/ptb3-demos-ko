# Randi — 1부터 n 사이 무작위 정수 추출

> 📘 원문 번역본: [Randi — 원문 충실 번역](../../docs-full-ko/PsychProbability/Randi.md)

`1`부터 `n` 사이의 정수에서 무작위 표본 하나 또는 지정한 크기 `dims`의 독립 무작위 정수 배열을 반환합니다.

## 자주 쓰는 예시

```matlab
targetIndex = Randi(4);
randomGrid = Randi(100, [3, 3]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `n` | 추출할 정수의 상한 (`1:n` 범위의 양의 정수 스칼라) | 필수 |
| `dims` | 반환할 독립 표본 배열의 크기 벡터 (예: `[3, 3]`) | `[1, 1]` (단일 정수) |

## 주의할 점

- `n`은 양의 정수 스칼라여야 하며, 내부적으로 `ceil(n * rand(dims))`을 계산합니다.
- 최신 MATLAB에는 소문자 내장 함수 `randi`도 있으므로 대소문자를 구분해 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/Randi](https://psychtoolbox.org/docs/Randi) · 확인: 2026-12-26 · 관련: [Ranint](Ranint.md), [RandSample](RandSample.md), [Sample](Sample.md), [Shuffle](Shuffle.md)</sub>
