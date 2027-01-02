# PsychPowerMate('GetHistory') — 배경 기록 가져오기 (Linux 전용)

`PsychPowerMate('StartHistory')`로 배경에서 수집한 버튼 누름·놓임과 노브 회전 이벤트 기록을 `4×n` 행렬로 가져오는 Linux 전용 명령입니다.

## 자주 쓰는 예시

```matlab
history = PsychPowerMate('GetHistory', handle);
dialPositions = history(1, :);
timestamps = history(3, :);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `PsychPowerMate('Open')`으로 연 PowerMate 장치 핸들 | 필수 |

## 주의할 점

- 반환 행렬 `history`의 각 열은 이벤트 1건이며, 1행은 노브 위치, 2행은 버튼 상태(`0`=놓임, `1`=눌림), 3행은 `GetSecs` 타임스탬프, 4행은 이벤트 종류(`0`=버튼, `1`=회전)입니다.
- Linux 전용 명령이며, 데이터를 가져오면 내부 기록 버퍼가 비워집니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPowerMate](https://psychtoolbox.org/docs/PsychPowerMate) · 확인: 2026-12-25 · 관련: [PsychPowerMate](PsychPowerMate.md), [PsychPowerMate('StartHistory')](PsychPowerMate-StartHistory.md), [PsychPowerMate('StopHistory')](PsychPowerMate-StopHistory.md), [PsychPowerMate('GetHistorySize')](PsychPowerMate-GetHistorySize.md)</sub>
