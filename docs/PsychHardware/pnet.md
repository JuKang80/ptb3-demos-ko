# pnet — MATLAB TCP·UDP 네트워크 통신 MEX 함수

> 📘 원문 번역본: [pnet — 원문 충실 번역](../../docs-full-ko/PsychHardware/pnet.md)

MATLAB에서 TCP 클라이언트·서버 소켓과 UDP 패킷을 통해 바이너리 배열·문자열·파일을 송수신하고 타임아웃과 바이트 순서(endianness)를 제어하는 저수준 MEX IO 함수입니다.

## 자주 쓰는 예시

```matlab
con = pnet('tcpconnect', '127.0.0.1', 5678);
pnet(con, 'setreadtimeout', 1.0);
pnet(con, 'printf', 'HELLO\n');
reply = pnet(con, 'readline');
pnet(con, 'close');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `con` | `tcpconnect`, `tcpsocket`, `tcplisten`, `udpsocket`이 반환한 연결/소켓 핸들(0 이상 정수) | 소켓 생성·`closeall` 시 불필요 |
| `command` | TCP(`'tcpconnect'`, `'tcpsocket'`, `'tcplisten'`), 입출력(`'write'`, `'printf'`, `'read'`, `'readline'`, `'readtofile'`, `'writefromfile'`), 제어(`'status'`, `'setreadtimeout'`, `'setwritetimeout'`, `'gethost'`, `'close'`, `'closeall'`), UDP(`'udpsocket'`, `'udpconnect'`, `'writepacket'`, `'readpacket'`) | 필수 |
| `varargin` | 호스트명, 포트, 데이터, 데이터 타입(`'char'`, `'double'` 등), 바이트 순서(`'network'`, `'native'`, `'swap'`, `'intel'`), `'view'`, `'noblock'` 등 | 명령별 기본값 |

## 주의할 점

- 연결/소켓 생성 실패 시 `-1`을 반환하며, 원격 측이 연결을 끊은 경우(`status == 0`)에도 자원 누수를 막기 위해 반드시 `pnet(con, 'close')`를 호출합니다.
- UDP는 패킷당 최대 약 65,500바이트까지 비차단 버퍼로 작성·송신(`writepacket`) 및 수신(`readpacket`)하며, 새 패킷을 받으면 이전 미읽음 데이터는 덮어쓰여집니다.
- `'read'`·`'readline'`에 `'view'`를 주면 버퍼를 비우지 않고 미리 보기만 하며, `'noblock'` 또는 `setreadtimeout` `0`과 조합해 비차단 폴링이 가능합니다.

---
<sub>출처: [psychtoolbox.org/docs/pnet](https://psychtoolbox.org/docs/pnet) · 확인: 2026-12-24 · 관련: [tcp_udp_ip](tcp_udp_ip.md), [pnet_putvar](pnet_putvar.md), [pnet_getvar](pnet_getvar.md), [pnet_remote](pnet_remote.md)</sub>
