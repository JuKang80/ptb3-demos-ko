# NetStation('FlushReadbuffer') — 읽기 버퍼 비우기

EGI NetStation 호스트와의 TCP/IP 통신 읽기 버퍼에 쌓여 있는 잔여 데이터를 비웁니다.

## 자주 쓰는 예시

```matlab
NetStation('FlushReadbuffer');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `status`, `errormsg` *(반환)* | 성공 시 `0` / 오류 메시지 문자열 | — |

## 주의할 점

- 이전 명령의 미처리 응답이 읽기 버퍼에 남아 후속 동기화나 이벤트 응답 처리에 간섭하는 것을 막을 때 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/NetStation](https://psychtoolbox.org/docs/NetStation) · 확인: 2026-12-25 · 관련: [NetStation](NetStation.md), [NetStation('Event')](NetStation-Event.md), [NetStation('Synchronize')](NetStation-Synchronize.md)</sub>
