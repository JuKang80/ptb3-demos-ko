# Ranint — 1부터 n 사이 무작위 정수 열 벡터 생성

> 📘 원문 번역본: [Ranint — 원문 충실 번역](../../docs-full-ko/PsychProbability/Ranint.md)

`1`부터 `n` 범위에서 무작위 정수 `dim`개를 추출해 반환합니다. 첫 번째 인자 `dim`을 생략하면 단일 정수 1개를 반환합니다.

## 자주 쓰는 예시

```matlab
singlePick = Ranint(10);
randomIndices = Ranint(5, 10);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `dim` | 추출할 무작위 정수 개수 (`dim x 1` 열 벡터 생성, 앞쪽 위치 선택 인자) | `1` (단일 정수 반환) |
| `n` | 추출할 정수의 상한 (`1:n` 범위) | 필수 |

## 주의할 점

- 역사적 이유로 선택 인자 `dim`이 첫 번째 자리에 오므로 2개 인자를 줄 때는 `Ranint(개수, 상한)` 순서로 전달합니다.
- 다차원 배열 크기 지정이 필요하거나 `Randi(상한, 크기)` 순서가 더 직관적이라면 `Randi`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Ranint](https://psychtoolbox.org/docs/Ranint) · 확인: 2026-12-26 · 관련: [Randi](Randi.md)</sub>
