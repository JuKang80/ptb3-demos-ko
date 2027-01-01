# QuestSd — 사후 PDF 표준편차로 역치 추정 불확실성 계산

> 📘 원문 번역본: [QuestSd — 원문 충실 번역](../../docs-full-ko/Quest/QuestSd.md)

QUEST 구조체의 사후 확률밀도함수(posterior PDF)에서 역치 추정치의 표준편차(`sd`)를 계산해 반환합니다.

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

- 실험 종료 후 `QuestMean`으로 최종 역치 추정치를 구할 때 추정 정밀도(불확실성)를 함께 확인하는 용도로 짝지어 사용합니다.
- 입력 `q`가 QUEST 구조체 벡터이면 반환값 `sd`도 같은 크기의 표준편차 벡터로 돌려줍니다.

---
<sub>출처: [psychtoolbox.org/docs/QuestSd](https://psychtoolbox.org/docs/QuestSd) · 확인: 2026-12-26 · 관련: [QuestMean](QuestMean.md), [QuestMode](QuestMode.md), [QuestQuantile](QuestQuantile.md), [QuestCreate](QuestCreate.md)</sub>
