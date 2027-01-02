# PsychRTBox('Clear') — 기록된 이벤트 버퍼 비우기

RTBox의 이벤트 감지를 잠시 멈추고 버퍼에 쌓인 기존 이벤트를 모두 삭제한 뒤, 이전 상태가 기록 중이었다면 자동으로 다시 시작하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychRTBox('Clear', boxHandle, 0, 0);  % 버퍼 비우고 기록 재개
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `syncClocks` | `1`이면 버퍼 초기화와 함께 호스트-박스 시계 재동기화 수행 | `0` |
| `dontRestart` | `1`이면 이벤트 버퍼를 비운 뒤 보고를 자동 재시작하지 않음 | `0` |

## 주의할 점

- 시행 시작 시점에 호출해 이전 시행이나 휴식 구간의 잔여 이벤트를 제거하는 용도로 자주 쓰며, `'Enable'`로 켠 원샷 트리거도 함께 재무장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('Start')](PsychRTBox-Start.md), [PsychRTBox('Stop')](PsychRTBox-Stop.md), [PsychRTBox('SyncClocks')](PsychRTBox-SyncClocks.md)</sub>
