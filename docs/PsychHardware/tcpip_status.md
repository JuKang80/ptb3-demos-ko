# tcpip_status — tcpip 연결·소켓 상태 코드 조회

열린 `tcpip` 핸들의 현재 연결 상태 코드를 반환해 연결 끊김(`0`)이나 클라이언트·서버 소켓 역할을 판별하는 함수입니다.

## 자주 쓰는 예시

```matlab
status = tcpip_status(fid);
if status == 0
    tcpip_close(fid);  % 연결 끊김 감지 시 닫기
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `fid` | 상태를 확인할 `tcpip` 연결 또는 소켓 핸들 | 필수 |

## 주의할 점

- 상태 코드는 `0`(`TCPIP_NOCONNECT`, 미연결/끊김), `1`(`TCPIP_SERVSOCKET`, 리스닝 소켓), `5`(`TCPIP_STDIO`, 미구현), `10`(`TCPIP_CLIENT`, `tcpip_open` 연결), `12`(`TCPIP_SERVER`, `tcpip_listen`/`tcpip_servopen` 연결)입니다.
- `status == 0`이 반환되면 상대 측 연결이 끊긴 것이므로 `tcpip_close(fid)`로 핸들을 정리합니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_status](https://psychtoolbox.org/docs/tcpip_status) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_open](tcpip_open.md), [tcpip_close](tcpip_close.md)</sub>
