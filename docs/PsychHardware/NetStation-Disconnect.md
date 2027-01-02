# NetStation('Disconnect') — NetStation 호스트 연결 해제

현재 연결된 EGI NetStation 호스트 컴퓨터와의 TCP/IP 연결을 종료합니다.

## 자주 쓰는 예시

```matlab
NetStation('StopRecording');
[status, errMsg] = NetStation('Disconnect');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `status`, `errormsg` *(반환)* | 성공 시 `0`, 실패 시 0이 아닌 코드 / 오류 메시지 문자열 | — |

## 주의할 점

- 실험을 마칠 때는 `NetStation('StopRecording')`을 먼저 호출해 기록을 종료한 뒤 연결을 끊습니다.

---
<sub>출처: [psychtoolbox.org/docs/NetStation](https://psychtoolbox.org/docs/NetStation) · 확인: 2026-12-25 · 관련: [NetStation](NetStation.md), [NetStation('Connect')](NetStation-Connect.md), [NetStation('StopRecording')](NetStation-StopRecording.md)</sub>
