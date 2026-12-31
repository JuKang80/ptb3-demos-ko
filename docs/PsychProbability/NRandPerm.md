# NRandPerm — 1부터 n 중 중복 없이 nret개 무작위 추출

> 📘 원문 번역본: [NRandPerm — 원문 충실 번역](../../docs-full-ko/PsychProbability/NRandPerm.md)

`1`부터 `n`까지의 정수 무작위 순열에서 중복 없이 `nret`개의 정수를 무작위로 선택해 반환합니다.

## 자주 쓰는 예시

```matlab
picked = NRandPerm(6, 4);
trialOrder = NRandPerm(20, 10);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `n` | 선택 대상 정수의 최댓값 (`1`부터 `n`까지) | 필수 |
| `nret` | 중복 없이 반환할 정수 개수 | 필수 |

## 주의할 점

- 내부적으로 MATLAB/Octave의 `rand`를 호출하므로 난수 생성기 상태(state)가 변경됩니다.
- 추출 결과를 정렬된 순서로 받고 싶으면 세 번째 인자를 지원하는 `ChooseKFromN`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/NRandPerm](https://psychtoolbox.org/docs/NRandPerm) · 확인: 2026-12-26 · 관련: [ChooseKFromN](ChooseKFromN.md), [Shuffle](Shuffle.md), [RandSample](RandSample.md)</sub>
