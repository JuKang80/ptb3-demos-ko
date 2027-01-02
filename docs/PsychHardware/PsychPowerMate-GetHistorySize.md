# PsychPowerMate('GetHistorySize') — 배경 기록 항목 수 조회 (Linux 전용)

현재 PowerMate 배경 기록 버퍼에 쌓여 있는 이벤트 항목 수를 반환하는 Linux 전용 명령입니다.

## 자주 쓰는 예시

```matlab
numItems = PsychPowerMate('GetHistorySize', handle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `PsychPowerMate('Open')`으로 연 PowerMate 장치 핸들 | 필수 |

## 주의할 점

- Linux에서만 지원되며, `historySize` 상한에 도달하기 전에 `GetHistory`로 기록을 회수해 버퍼를 비워야 새 이벤트 손실을 막을 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPowerMate](https://psychtoolbox.org/docs/PsychPowerMate) · 확인: 2026-12-25 · 관련: [PsychPowerMate](PsychPowerMate.md), [PsychPowerMate('GetHistory')](PsychPowerMate-GetHistory.md), [PsychPowerMate('StartHistory')](PsychPowerMate-StartHistory.md)</sub>
