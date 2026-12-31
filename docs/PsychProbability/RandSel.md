# RandSel — 배열에서 복원 추출로 무작위 선택

> 📘 원문 번역본: [RandSel — 원문 충실 번역](../../docs-full-ko/PsychProbability/RandSel.md)

입력 배열 `in`에서 중복을 허용하는 복원 추출(sampling with replacement) 방식으로 원소를 무작위 선택해 반환합니다.

## 자주 쓰는 예시

```matlab
trialColors = RandSel({'red', 'green', 'blue'}, 12);
stimGrid = RandSel(1:5, [4, 4]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `in` | 표본을 추출할 입력 배열 (자료형·차원 수 제한 없음) | 필수 |
| `n` | 추출할 개수(스칼라 시 `1 x n` 반환) 또는 출력 크기 벡터(예: `[10, 10, 5]`) | 필수 |

## 주의할 점

- 복원 추출이므로 같은 원소가 여러 번 뽑힐 수 있습니다.
- 중복 없는 비복원 추출이 필요하면 `URandSel`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/RandSel](https://psychtoolbox.org/docs/RandSel) · 확인: 2026-12-26 · 관련: [URandSel](URandSel.md), [RandLim](RandLim.md), [RandSample](RandSample.md)</sub>
