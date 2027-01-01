# QuestPdf — 후보 역치에서의 QUEST 확률밀도 조회

> 📘 원문 번역본: [QuestPdf — 원문 충실 번역](../../docs-full-ko/Quest/QuestPdf.md)

QUEST 구조체 `q`에서 지정한 후보 역치 `t`에 해당하는 확률밀도(PDF) 값을 반환합니다.

## 자주 쓰는 예시

```matlab
threshold = QuestMean(q);
pdfVal = QuestPdf(q, threshold);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `q` | 사후 PDF가 저장된 QUEST 구조체 또는 구조체 벡터 | 필수 |
| `t` | 확률밀도를 조회할 후보 역치 값 또는 `q`와 같은 크기의 벡터 | 필수 |

## 주의할 점

- 반환되는 확률밀도 값은 정규화되지 않았을 수 있으므로, 확률 분포로 해석하거나 비교할 때는 필요에 따라 정규화합니다.
- `q`와 `t`에 같은 크기의 벡터를 함께 전달하면 같은 크기의 확률밀도 벡터를 한 번에 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/QuestPdf](https://psychtoolbox.org/docs/QuestPdf) · 확인: 2026-12-26 · 관련: [QuestP](QuestP.md), [QuestMode](QuestMode.md), [QuestMean](QuestMean.md), [QuestRecompute](QuestRecompute.md)</sub>
