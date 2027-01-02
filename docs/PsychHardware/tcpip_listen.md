# tcpip_listen — 서버 리스닝 소켓에서 클라이언트 연결 수락

> 📘 원문 번역본: [tcpip_listen — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_listen.md)

`tcpip_servsocket`으로 열어 둔 리스닝 소켓에 대기 중인 클라이언트 연결이 있는지 비차단으로 확인하고, 연결이 있으면 통신 핸들을, 없으면 `-1`을 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
sock = tcpip_servsocket(4444);
fid = tcpip_listen(sock);
if fid >= 0
    tcpip_write(fid, 'CONNECTED\n');
    tcpip_close(fid);
end
tcpip_close(sock);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `socket` | `tcpip_servsocket(port)`로 생성한 리스닝 소켓 핸들 | 필수 |

## 주의할 점

- 비차단으로 동작해 대기 중인 연결이 없으면 즉시 `-1`을 반환하며, 사용이 끝난 리스닝 소켓과 수락된 클라이언트 연결 핸들 모두 `tcpip_close`로 닫아야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_listen](https://psychtoolbox.org/docs/tcpip_listen) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_servsocket](tcpip_servsocket.md), [tcpip_close](tcpip_close.md), [tcpip_servopen](tcpip_servopen.md)</sub>
