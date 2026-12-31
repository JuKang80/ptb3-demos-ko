# UniqueNoSorting — 정렬 없이 등장 순서대로 고유 원소 추출

> 📘 원문 번역본: [UniqueNoSorting — 원문 충실 번역](../../docs-full-ko/PsychProbability/UniqueNoSorting.md)

벡터 `sequence`의 고유 원소를 오름차순 정렬 없이 최초 등장 순서 또는 최종 등장 순서를 유지해 반환합니다.

## 자주 쓰는 예시

```matlab
firstOrder = UniqueNoSorting([3, 1, 2, 1, 3]);
lastOrder = UniqueNoSorting([3, 1, 2, 1, 3], 'last');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sequence` | 고유 원소를 추출할 입력 벡터 | 필수 |
| `mode` | 순서 기준 (`'first'`: 최초 등장 순서, `'last'`: 최종 등장 순서) | `'first'` |

## 주의할 점

- MATLAB 내장 `unique`는 기본적으로 값을 오름차순 정렬하지만, 이 함수는 원래 벡터의 등장 순서를 보존합니다.
- 각 고유 원소의 출현 횟수까지 함께 집계하려면 `UniqueAndN`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/UniqueNoSorting](https://psychtoolbox.org/docs/UniqueNoSorting) · 확인: 2026-12-26 · 관련: [UniqueAndN](UniqueAndN.md)</sub>
