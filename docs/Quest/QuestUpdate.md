# QuestUpdate — 시행 결과로 QUEST 이력과 사후 PDF 갱신

> 📘 원문 번역본: [QuestUpdate — 원문 충실 번역](../../docs-full-ko/Quest/QuestUpdate.md)

완료된 시행의 실제 자극 강도와 관찰자 반응을 QUEST 구조체 `q`에 기록하고, 설정에 따라 사후 확률밀도함수(PDF)를 갱신합니다.

## 자주 쓰는 예시

```matlab
intensity = QuestQuantile(q);
response = 1; % 1: 정답/예, 0: 오답/아니오
q = QuestUpdate(q, intensity, response);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `q` | 갱신할 QUEST 구조체 | 필수 |
| `intensity` | 해당 시행에서 **실제로 제시한** 자극 강도 | 필수 |
| `response` | 해당 시행의 관찰자 반응 (`0` 또는 `1`) | 필수 |

## 주의할 점

- 시행 이력(`q.intensity`, `q.response`)은 항상 기록되지만, 사후 분포 `q.pdf`는 `q.updatePdf`가 참일 때만 즉시 갱신됩니다.
- `q.updatePdf`를 꺼 두었거나 나중에 분포를 다시 계산해야 한다면 언제든 `QuestRecompute`로 누적 이력에서 `q.pdf`를 재구성할 수 있습니다.
- 장비 한계나 양자화 때문에 추천 강도를 조정해 제시했다면 추천값이 아니라 실제로 제시한 강도를 `intensity`로 전달해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/QuestUpdate](https://psychtoolbox.org/docs/QuestUpdate) · 확인: 2026-12-26 · 관련: [QuestCreate](QuestCreate.md), [QuestRecompute](QuestRecompute.md), [QuestQuantile](QuestQuantile.md), [QuestMean](QuestMean.md)</sub>
