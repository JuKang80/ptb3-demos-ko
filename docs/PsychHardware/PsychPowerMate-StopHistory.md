# PsychPowerMate('StopHistory') — 배경 기록 중지 (Linux 전용)

배경에서 진행 중인 PowerMate 버튼 및 노브 회전 이벤트 기록을 중지하는 Linux 전용 명령입니다.

## 자주 쓰는 예시

```matlab
PsychPowerMate('StopHistory', handle);
history = PsychPowerMate('GetHistory', handle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `PsychPowerMate('Open')`으로 연 PowerMate 장치 핸들 | 필수 |

## 주의할 점

- 중지 후 `StartHistory`를 호출해 이어서 기록하거나, `clearHistory=1`로 기존 데이터를 비우고 새로 기록을 시작할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPowerMate](https://psychtoolbox.org/docs/PsychPowerMate) · 확인: 2026-12-25 · 관련: [PsychPowerMate](PsychPowerMate.md), [PsychPowerMate('StartHistory')](PsychPowerMate-StartHistory.md), [PsychPowerMate('GetHistory')](PsychPowerMate-GetHistory.md)</sub>
