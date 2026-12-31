# ChooseKFromN — 1부터 n 중 중복 없이 k개 정수 뽑기

> 📘 원문 번역본: [ChooseKFromN — 원문 충실 번역](../../docs-full-ko/PsychProbability/ChooseKFromN.md)

`1`부터 `n`까지의 정수 가운데 중복 없이 서로 다른 `k`개의 정수를 무작위로 선택해 반환합니다. 세 번째 인자로 반환 순서를 무작위로 유지할지 정렬할지 선택할 수 있습니다.

## 자주 쓰는 예시

```matlab
picked = ChooseKFromN(10, 4);
pickedSorted = ChooseKFromN(10, 4, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `n` | 선택 대상 정수의 범위 크기 (`n`개 중 선택) | 필수 |
| `k` | 중복 없이 추출할 정수 개수 | 필수 |
| `unique` | 반환 순서 지정 (`0`: 무작위 순서, `1`: 정렬된 순서) | `0` (무작위 순서) |

## 주의할 점

- 세 번째 인자 이름이 `unique`이지만 중복 허용 여부가 아니라 정렬 여부를 제어하며, 추출 결과는 항상 중복 없는 서로 다른 정수로 반환됩니다.
- MATLAB 내장 `nchoosek`와의 이름 충돌을 피하기 위해 `ChooseKFromN`이라는 이름을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/ChooseKFromN](https://psychtoolbox.org/docs/ChooseKFromN) · 확인: 2026-12-26 · 관련: [NRandPerm](NRandPerm.md), [RandSample](RandSample.md), [Shuffle](Shuffle.md)</sub>
