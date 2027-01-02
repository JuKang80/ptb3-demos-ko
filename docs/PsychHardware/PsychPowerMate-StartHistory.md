# PsychPowerMate('StartHistory') — 배경 기록 시작 (Linux 전용)

PowerMate의 버튼 누름·놓임과 노브 회전 이벤트를 배경에서 자동 기록하기 시작하는 Linux 전용 명령입니다.

## 자주 쓰는 예시

```matlab
PsychPowerMate('StartHistory', handle, 1);  % 기존 기록을 지우고 새로 기록 시작
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `PsychPowerMate('Open')`으로 연 PowerMate 장치 핸들 | 필수 |
| `clearHistory` | `1`이면 기록 시작 전 기존 버퍼 내용을 삭제 | `0` |

## 주의할 점

- Linux에서만 지원되며, 수집한 데이터는 `PsychPowerMate('GetHistory', handle)`로 조회하고 `StopHistory`로 중단합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPowerMate](https://psychtoolbox.org/docs/PsychPowerMate) · 확인: 2026-12-25 · 관련: [PsychPowerMate](PsychPowerMate.md), [PsychPowerMate('StopHistory')](PsychPowerMate-StopHistory.md), [PsychPowerMate('GetHistory')](PsychPowerMate-GetHistory.md), [PsychPowerMate('GetHistorySize')](PsychPowerMate-GetHistorySize.md)</sub>
