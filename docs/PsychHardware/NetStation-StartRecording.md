# NetStation('StartRecording') — 기록 시작 지시

연결된 EGI NetStation 호스트에 EEG 데이터 기록 시작을 지시합니다.

## 자주 쓰는 예시

```matlab
NetStation('Synchronize');
[status, errMsg] = NetStation('StartRecording');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `status`, `errormsg` *(반환)* | 성공 시 `0` / 오류 메시지 문자열 | — |

## 주의할 점

- 기록 시작 전에 `NetStation('Connect')`와 `NetStation('Synchronize')`(또는 `GetNTPSynchronize`)를 먼저 완료해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/NetStation](https://psychtoolbox.org/docs/NetStation) · 확인: 2026-12-25 · 관련: [NetStation](NetStation.md), [NetStation('StopRecording')](NetStation-StopRecording.md), [NetStation('Synchronize')](NetStation-Synchronize.md)</sub>
