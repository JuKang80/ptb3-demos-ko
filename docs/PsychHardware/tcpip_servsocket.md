# tcpip_servsocket — 포트에 바인딩된 서버 리스닝 소켓 생성

지정한 로컬 TCP 포트에 바인딩된 리스닝(listening) 소켓을 생성하고 `tcpip_listen`으로 클라이언트 연결을 수락할 수 있는 핸들을 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
sock = tcpip_servsocket(4444);
if sock ~= -1
    fid = tcpip_listen(sock);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `port` | 바인딩할 로컬 TCP 포트 번호 | 필수 |

## 주의할 점

- 성공하면 리스닝 소켓 핸들을, 포트 점유 등으로 실패하면 `-1`을 반환하며, 종료 시 `tcpip_close(sock)`으로 닫아야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_servsocket](https://psychtoolbox.org/docs/tcpip_servsocket) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_listen](tcpip_listen.md), [tcpip_close](tcpip_close.md), [tcpip_servopen](tcpip_servopen.md)</sub>
