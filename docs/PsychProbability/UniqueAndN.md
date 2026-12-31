# UniqueAndN — 정렬된 고유 원소와 출현 횟수 집계

> 📘 원문 번역본: [UniqueAndN — 원문 충실 번역](../../docs-full-ko/PsychProbability/UniqueAndN.md)

입력 배열 `input`에서 정렬된 고유 원소(또는 고유 행)와 각 항목이 몇 번 등장했는지 출현 빈도를 함께 반환합니다.

## 자주 쓰는 예시

```matlab
[uniqueVals, counts] = UniqueAndN([3, 1, 2, 3, 1, 3]);
[uniqueRows, rowCounts] = UniqueAndN(conditionMatrix, true);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `input` | 고유 항목과 출현 횟수를 집계할 입력 배열 | 필수 |
| `operateByRow` | `true`이면 개별 원소 대신 고유 행 단위로 집계 | `false` |

## 주의할 점

- 반환되는 `uniques`는 오름차순으로 정렬되며, `n`의 각 원소가 대응하는 항목의 출현 횟수를 나타냅니다.
- 정렬하지 않고 원래 등장 순서대로 고유 원소만 추출하려면 `UniqueNoSorting`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/UniqueAndN](https://psychtoolbox.org/docs/UniqueAndN) · 확인: 2026-12-26 · 관련: [UniqueNoSorting](UniqueNoSorting.md)</sub>
