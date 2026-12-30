# WaitSecs — 지정 시간 또는 목표 시각까지 고정밀 대기

> 📘 원문 번역본: [WaitSecs — 원문 충실 번역](../../docs-full-ko/PsychBasic/WaitSecs.md)

지정한 초(seconds)만큼 또는 특정 시스템 시각까지 고정밀로 대기하고, 대기가 끝난 실제 `GetSecs` 시각(`realWakeupTimeSecs`)을 선택적으로 반환합니다.

## 자주 쓰는 예시

```matlab
stimDuration = 0.5;
realWakeupTime = WaitSecs(stimDuration);        % 0.5초 동안 정밀 대기
targetTime = GetSecs + 1.0;
WaitSecs('UntilTime', targetTime);              % 목표 시각까지 무드리프트 대기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `waitPeriodSecs` | 대기할 시간(초). `'YieldSecs'`와 함께 쓰면 낮은 정밀도로 느슨하게 대기 | 필수 (`'UntilTime'` 제외) |
| `'UntilTime', whenSecs` | 상대 구간 대신 절대 시스템 시각 `whenSecs`까지 대기 (누적 오차 방지) | 선택 |
| `'YieldSecs', waitPeriodSecs` | 정밀도 요구가 낮을 때 최소 `waitPeriodSecs`초 동안 느슨하게 대기 | 선택 |

## 주의할 점

- **대기 중 `Ctrl+C` 중단 불가**: macOS와 Windows MATLAB에서는 `WaitSecs`가 실행되는 동안 `Ctrl+C` 중단 키가 무시되므로, 비정상적으로 긴 대기 시간을 전달하지 않습니다.
- **최초 호출 지연 방지**: MEX·M 파일을 처음 실행할 때는 디스크 로드에 수백 밀리초가 걸리므로, 정밀 타이밍 구간 전에 `WaitSecs`와 관련 함수를 미리 한 번 호출하고 변수를 사전 할당합니다.
- **OS별 동작 및 정밀도**: 잘 설정된 시스템에서 실시간 우선순위(`Priority`)와 함께 쓰면 약 1 ms 수준까지 정밀하며, MATLAB 내장 `pause`보다 훨씬 정확합니다. macOS와 Linux에서는 대기 중 스레드를 슬립시켜 CPU를 양보하므로 모든 `Priority` 설정에서 안전합니다.

---
<sub>출처: [psychtoolbox.org/docs/WaitSecs](https://psychtoolbox.org/docs/WaitSecs) · 확인: 2026-12-22 · 관련: [GetSecs](GetSecs.md), [GetSecsTick](GetSecsTick.md), [GetTicks](GetTicks.md), [WaitTicks](WaitTicks.md), [Priority](Priority.md)</sub>
