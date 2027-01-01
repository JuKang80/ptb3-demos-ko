# QuestMode — 사후 PDF 최빈값으로 QUEST 역치 추정치 계산

> 📘 원문 번역본: [QuestMode — 원문 충실 번역](../../docs-full-ko/Quest/QuestMode.md)

QUEST 구조체의 사후 확률밀도함수(posterior PDF)에서 최빈값(mode) 역치 추정치와 해당 지점의 비정규화 PDF 값을 반환합니다.

## 자주 쓰는 예시

```matlab
[threshold, pdfVal] = QuestMode(q);
thresholdSd = QuestSd(q);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `q` | 시행 데이터가 반영된 QUEST 구조체 | 필수 |

## 주의할 점

- Watson & Pelli(1983)의 원래 QUEST 절차에서 권장한 역치 추정 방식이며, 현재는 최종 역치 추정치로 `QuestMean`을 사용하는 방식이 더 널리 권장됩니다.
- 두 번째 반환값 `p`는 정규화되지 않은(unnormalized) PDF 값이므로 절대 확률밀도가 아니라 상대 비교용으로 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/QuestMode](https://psychtoolbox.org/docs/QuestMode) · 확인: 2026-12-26 · 관련: [QuestMean](QuestMean.md), [QuestQuantile](QuestQuantile.md), [QuestPdf](QuestPdf.md), [QuestSd](QuestSd.md)</sub>
