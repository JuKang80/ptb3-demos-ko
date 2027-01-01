# QuestMean — 사후 PDF 평균으로 QUEST 역치 추정치 계산

> 📘 원문 번역본: [QuestMean — 원문 충실 번역](../../docs-full-ko/Quest/QuestMean.md)

QUEST 구조체의 사후 확률밀도함수(posterior PDF) 평균을 계산해 현재 역치 추정치를 반환합니다.

## 자주 쓰는 예시

```matlab
threshold = QuestMean(q);
thresholdSd = QuestSd(q);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `q` | 시행 데이터가 반영된 QUEST 구조체 또는 QUEST 구조체 벡터 | 필수 |

## 주의할 점

- Pelli(1987)와 King-Smith et al.(1994)이 권장하는 최종 역치 추정 방식으로, 매 시행 강도는 `QuestQuantile` 또는 `QuestMean`으로 선택하고 실험 종료 후 `QuestMean`과 `QuestSd`로 최종 결과를 산출합니다.
- 입력 `q`가 QUEST 구조체 벡터이면 반환값 역시 같은 크기의 역치 추정치 벡터로 돌려줍니다.

---
<sub>출처: [psychtoolbox.org/docs/QuestMean](https://psychtoolbox.org/docs/QuestMean) · 확인: 2026-12-26 · 관련: [QuestMode](QuestMode.md), [QuestQuantile](QuestQuantile.md), [QuestSd](QuestSd.md), [QuestCreate](QuestCreate.md)</sub>
