# URandSel — 배열에서 비복원 추출로 무작위 선택

> 📘 원문 번역본: [URandSel — 원문 충실 번역](../../docs-full-ko/PsychProbability/URandSel.md)

입력 배열 `in`에서 각 원소를 최대 한 번만 뽑는 비복원 추출(sampling without replacement) 방식으로 원소를 무작위 선택해 반환합니다.

## 자주 쓰는 예시

```matlab
pickedStim = URandSel({'A', 'B', 'C', 'D', 'E'}, 3);
stimGrid = URandSel(1:20, [2, 5]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `in` | 비복원 표본을 추출할 입력 배열 (자료형·차원 수 제한 없음) | 필수 |
| `n` | 추출할 개수(스칼라 시 `1 x n` 반환) 또는 출력 크기 벡터(예: `[2, 5]`) | 필수 |

## 주의할 점

- 요청한 총 원소 수(`n` 또는 `prod(n)`)가 `numel(in)`보다 크면 오류가 발생합니다.
- 중복을 허용하는 복원 추출이 필요하면 `RandSel`을, `1:n` 정수 범위 비복원 추출은 `NRandPerm`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/URandSel](https://psychtoolbox.org/docs/URandSel) · 확인: 2026-12-26 · 관련: [RandSel](RandSel.md), [NRandPerm](NRandPerm.md)</sub>
