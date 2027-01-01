# QuestBetaAnalysis — QUEST 데이터에서 역치와 기울기(beta) 동시 추정

> 📘 원문 번역본: [QuestBetaAnalysis — 원문 충실 번역](../../docs-full-ko/Quest/QuestBetaAnalysis.md)

심리측정 함수의 기울기 `beta`를 자유 매개변수로 두고 QUEST 시행 데이터를 재분석해 역치(`logC`)와 `beta`의 평균 추정치를 출력하고 `beta` 추정값을 반환합니다.

## 자주 쓰는 예시

```matlab
betaEstimate = QuestBetaAnalysis(q);
betaEstimate = QuestBetaAnalysis(q, logFileId);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `q` | 시행 기록이 누적된 QUEST 구조체 또는 구조체 벡터 | 필수 |
| `fid` | 분석 결과(`logC`, `beta`, `gamma` 등)를 출력할 파일 식별자(또는 식별자 벡터) | `1` (명령 창) |

## 주의할 점

- `gamma`(우연 정답률)는 `q`에 미리 고정된 값을 유지하며, 역치(`logC`)와 `beta` 두 매개변수만 자유롭게 추정합니다.
- 전체 `q` 벡터에 걸쳐 공통 정규화를 수행하기 위해 내부적으로 `QuestRecompute`의 PDF 정규화가 비활성화되므로, **시행 수가 약 1,000회에 가까워지면 PDF가 수치 언더플로우(underflow)**를 일으켜 일부 `beta` 후보가 0-확률 경고와 함께 제외될 수 있습니다. 시행 수를 약 1,000회 미만으로 유지하는 것이 안전합니다.

---
<sub>출처: [psychtoolbox.org/docs/QuestBetaAnalysis](https://psychtoolbox.org/docs/QuestBetaAnalysis) · 확인: 2026-12-26 · 관련: [QuestCreate](QuestCreate.md), [QuestRecompute](QuestRecompute.md), [QuestDemo](QuestDemo.md)</sub>
