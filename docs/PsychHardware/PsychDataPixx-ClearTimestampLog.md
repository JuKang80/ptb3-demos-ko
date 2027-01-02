# PsychDataPixx('ClearTimestampLog') — 타임스탬프 로그 비우기

지금까지 내부에 수집된 시각 자극 시작 시점(onset) 타임스탬프 로그를 모두 삭제합니다.

## 자주 쓰는 예시

```matlab
PsychDataPixx('LogOnsetTimestamps', 2);
PsychDataPixx('ClearTimestampLog');     % 새 블록 시작 전 기존 기록 초기화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 추가 인자 없이 누적된 타임스탬프 로그를 초기화 | — |

## 주의할 점

- 필요한 기록을 저장하기 전에 호출하면 기존 타임스탬프가 영구 삭제되므로 먼저 `PsychDataPixx('GetTimestampLog', 1)`로 꺼내 둡니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('LogOnsetTimestamps')](PsychDataPixx-LogOnsetTimestamps.md), [PsychDataPixx('GetTimestampLog')](PsychDataPixx-GetTimestampLog.md)</sub>
