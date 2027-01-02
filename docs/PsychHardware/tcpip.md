# tcpip — iViewXToolbox TCP/IP 툴박스 개요 (v1.2.x)

> 📘 원문 번역본: [tcpip — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip.md)

`iViewXToolbox` 하위에 포함된 Peter Rydesaeter의 구형 TCP/IP Toolbox(v1.2.x, GNU GPL)로, `tcpipmex` 기반의 비차단 TCP 소켓 통신, 파일·변수 전송 및 원격 `feval` 함수군을 제공합니다.

## 자주 쓰는 예시

```matlab
fid = tcpip_open('127.0.0.1', 4444);
tcpip_write(fid, 'HELLO\n');
reply = tcpip_readln(fid, 256);
tcpip_close(fid);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(폴더 개요)* | 연결(`tcpip_open`, `tcpip_servsocket`, `tcpip_listen`, `tcpip_close`), I/O(`tcpip_read`, `tcpip_readln`, `tcpip_write`, `tcpip_viewbuff`, `tcpip_status`), 전송(`tcpip_sendfile`, `tcpip_getfile`, `tcpip_sendvar`, `tcpip_getvar`), 원격 실행(`tcpip_feval*`, `tcpip_calc_server`) 포함 | — |

## 주의할 점

- `tcpip_servopen`과 `tcpip_write`를 제외한 모든 I/O 함수는 비차단(non-blocking)으로 동작합니다.
- 새 코드에서는 후속 2.x API인 `pnet`(`tcp_udp_ip` 폴더) 사용이 권장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip](https://psychtoolbox.org/docs/tcpip) · 확인: 2026-12-24 · 관련: [tcp_udp_ip](tcp_udp_ip.md), [pnet](pnet.md), [tcpip_open](tcpip_open.md), [tcpip_read](tcpip_read.md), [tcpip_write](tcpip_write.md)</sub>
