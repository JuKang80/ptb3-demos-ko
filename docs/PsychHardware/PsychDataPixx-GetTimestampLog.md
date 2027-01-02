# PsychDataPixx('GetTimestampLog') — 기록된 타임스탬프 전체 가져오기

지금까지 기록된 모든 시각 자극 시작 시점(onset) 타임스탬프를 `3 x n` 행렬로 한꺼번에 반환합니다.

## 자주 쓰는 예시

```matlab
timestampLog = PsychDataPixx('GetTimestampLog', 1);   % 세션 끝 고정밀 재매핑
boxTimes = timestampLog(1, :);
getsecsTimes = timestampLog(2, :);
flipCounts = timestampLog(3, :);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `remapPrecise` | `1`이면 2행 `GetSecs` 값을 고정밀 보정 절차로 계산, `0`이면 빠른 근사 변환 | `0` |
| `log` *(반환)* | `3 x n` 행렬(1행: Datapixx 시계, 2행: `GetSecs` 시계, 3행: Flip 일련번호) | — |

## 주의할 점

- `remapPrecise = 1`은 최대 약 1초가 걸리지만 높은 시간 정밀도를 위해 강력히 권장되므로, 보통 실험 세션 종료 직전에 한 번 호출합니다.
- 로그를 초기화하려면 `PsychDataPixx('ClearTimestampLog')`를 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('LogOnsetTimestamps')](PsychDataPixx-LogOnsetTimestamps.md), [PsychDataPixx('ClearTimestampLog')](PsychDataPixx-ClearTimestampLog.md), [PsychDataPixx('BoxsecsToGetsecs')](PsychDataPixx-BoxsecsToGetsecs.md)</sub>
