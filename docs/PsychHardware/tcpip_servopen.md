# tcpip_servopen — 차단형 TCP/IP 서버 소켓 열기 (구식)

지정한 포트에서 TCP/IP 서버 소켓을 열고 클라이언트가 접속할 때까지 실행을 차단(blocking)하며 대기한 뒤 연결 핸들을 반환하는 구식 호환용 함수입니다.

## 자주 쓰는 예시

```matlab
fid = tcpip_servopen(4444);
if fid ~= -1
    tcpip_write(fid, 'HELLO\n');
    tcpip_close(fid);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `port` | 클라이언트 접속을 대기할 로컬 TCP 포트 번호 | 필수 |

## 주의할 점

- 하위 호환성 유지 목적으로만 남아 있는 구식(obsolete) 함수이며, 실패 시 `-1`을 반환합니다.
- 새 코드에서는 비차단 다중 연결을 지원하는 `tcpip_servsocket` + `tcpip_listen` 조합 또는 `pnet('tcpsocket', ...)`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_servopen](https://psychtoolbox.org/docs/tcpip_servopen) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_servsocket](tcpip_servsocket.md), [tcpip_listen](tcpip_listen.md), [tcpip_close](tcpip_close.md)</sub>
