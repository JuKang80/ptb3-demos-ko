# QuestSimulate — 가상 관찰자 반응 시뮬레이션

> 📘 원문 번역본: [QuestSimulate — 원문 충실 번역](../../docs-full-ko/Quest/QuestSimulate.md)

실제 역치가 `tActual`인 가상 관찰자에게 자극 강도 `intensity`를 제시했을 때의 반응을 시뮬레이션해 반환합니다.

## 자주 쓰는 예시

```matlab
intensity = QuestQuantile(q);
response = QuestSimulate(q, intensity, trueThreshold);
q = QuestUpdate(q, intensity, response);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `q` | 심리측정 함수 정보가 담긴 QUEST 구조체 | 필수 |
| `intensity` | 가상 관찰자에게 제시할 자극 강도 | 필수 |
| `tActual` | 가상 관찰자의 실제 역치(true threshold) | 필수 |
| `plotIt` | 시각화 모드 (`0`: 미표시, `1`: 현재 시행만 색상 구분, `2`: 전체 시행 색상 구분) | `0` |

## 주의할 점

- 실제 참가자 없이 실험 루프의 동작과 QUEST 수렴 속도를 미리 검증할 때 유용합니다.
- `plotIt`을 `1`로 주면 이전 시행은 검정, 현재 시행은 긍정 반응 초록·부정 반응 빨강으로 그리며, `2`로 주면 모든 시행을 긍정(초록)과 부정(빨강)으로 구분해 표시합니다.

---
<sub>출처: [psychtoolbox.org/docs/QuestSimulate](https://psychtoolbox.org/docs/QuestSimulate) · 확인: 2026-12-26 · 관련: [QuestUpdate](QuestUpdate.md), [QuestDemo](QuestDemo.md), [QuestQuantile](QuestQuantile.md), [QuestRecompute](QuestRecompute.md)</sub>
