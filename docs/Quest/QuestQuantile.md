# QuestQuantile — 다음 시행 최적 강도 및 사후 분포 분위수 계산

> 📘 원문 번역본: [QuestQuantile — 원문 충실 번역](../../docs-full-ko/Quest/QuestQuantile.md)

QUEST 사후 확률밀도함수(posterior PDF)에서 지정한 분위수(quantile)를 계산하거나, 인자를 생략해 다음 시행에서 정보량이 가장 큰 추천 자극 강도를 반환합니다.

## 자주 쓰는 예시

```matlab
nextIntensity = QuestQuantile(q);
medianThreshold = QuestQuantile(q, 0.5);
ci90 = [QuestQuantile(q, 0.05), QuestQuantile(q, 0.95)];
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `q` | 사후 PDF와 최적 분위수 정보가 저장된 QUEST 구조체 | 필수 |
| `quantileOrder` | 조회할 분위수 (`0`과 `1` 사이 확률값, 예: `0.5`, `0.05`, `0.95`) | `q`에 저장된 최적 분위수 사용 |

## 주의할 점

- `quantileOrder`를 생략하면 `QuestCreate`와 `QuestRecompute`가 미리 계산해 둔 최적 분위수(Pelli, 1987)를 사용해 다음 시행에 가장 정보량이 큰 검사 강도를 추천합니다.
- `0.05`와 `0.95`로 두 번 호출하면 사후 분포 기반 90% 신뢰구간(confidence interval)을 간단히 구할 수 있습니다.
- 매 시행 강도 추천에는 `QuestQuantile(q)`을 쓰고, 실험 종료 후 최종 역치 추정에는 `QuestMean(q)`을 사용하는 조합이 권장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/QuestQuantile](https://psychtoolbox.org/docs/QuestQuantile) · 확인: 2026-12-26 · 관련: [QuestCreate](QuestCreate.md), [QuestRecompute](QuestRecompute.md), [QuestMean](QuestMean.md), [QuestMode](QuestMode.md)</sub>
