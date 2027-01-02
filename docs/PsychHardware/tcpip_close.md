# tcpip_close — 열린 tcpip 연결·소켓 닫기

> 📘 원문 번역본: [tcpip_close — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_close.md)

`tcpip_open`, `tcpip_servsocket`, `tcpip_listen` 등으로 연 TCP/IP 연결 또는 리스닝 소켓을 닫는 함수입니다.

## 자주 쓰는 예시

```matlab
tcpip_close(fid);   % 지정한 연결 닫기
tcpip_close;        % 인자 생략 시 기본 연결 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `fid` | `tcpip_open` 또는 `tcpip_servsocket`/`tcpip_listen`이 반환한 연결 핸들 | 기본 연결 닫기 |

## 주의할 점

- 원격 측에서 연결이 끊긴 상태(`tcpip_status(fid) == 0`)여도 소켓 자원을 해제하기 위해 반드시 `tcpip_close(fid)`를 호출해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_close](https://psychtoolbox.org/docs/tcpip_close) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_open](tcpip_open.md), [tcpip_status](tcpip_status.md)</sub>
