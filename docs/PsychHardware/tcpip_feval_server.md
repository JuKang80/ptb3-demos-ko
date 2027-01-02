# tcpip_feval_server — 열린 연결에서 원격 feval 호출 처리

> 📘 원문 번역본: [tcpip_feval_server — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_feval_server.md)

이미 수립된 TCP/IP 연결 `ip_fid`에서 클라이언트가 `tcpip_feval`로 전송한 원격 함수 실행 요청 패킷을 대기·수신해 처리하는 서버 함수입니다.

## 자주 쓰는 예시

```matlab
sock = tcpip_servsocket(26789);
fid = tcpip_listen(sock);
if fid >= 0
    tcpip_feval_server(fid);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ip_fid` | 클라이언트와 연결된 열린 `tcpip` 핸들 | 필수 |

## 주의할 점

- 소켓 열기와 대기를 한 번에 실행하는 독립 서버가 필요하면 `tcpip_calc_server`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_feval_server](https://psychtoolbox.org/docs/tcpip_feval_server) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_calc_server](tcpip_calc_server.md), [tcpip_feval](tcpip_feval.md), [tcpip_feval_end](tcpip_feval_end.md)</sub>
