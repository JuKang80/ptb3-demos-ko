# tcp_udp_ip — TCP/UDP 네트워크 통신·원격 MATLAB 제어 폴더 개요

> 📘 원문 번역본: [tcp_udp_ip — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcp_udp_ip.md)

Peter Rydesaeter가 작성한 GNU GPL 라이선스의 TCP/UDP/IP Toolbox v2.x 폴더로, `pnet` MEX 함수와 원격 MATLAB 제어·변수 전송·UDP·HTTP 데모를 포함합니다.

## 자주 쓰는 예시

```matlab
% tcp_udp_ip 툴박스 구성 파일과 pnet 도움말 확인
help tcp_udp_ip;
help pnet;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(폴더 개요)* | 핵심 `pnet`(`pnet.c`), 변수 전송 `pnet_putvar`/`pnet_getvar`, 원격 제어 `pnet_remote`, 데모(`popmail_demo`, `udp_plotter_demo`, `udp_send_demo`, `webget_demo`, `webserver_demo`) 포함 | — |

## 주의할 점

- 구형 1.x 버전의 `tcpip_*` 함수군 대신 최신 2.x API인 `pnet` 기반 함수를 사용하는 것이 표준입니다.

---
<sub>출처: [psychtoolbox.org/docs/tcp_udp_ip](https://psychtoolbox.org/docs/tcp_udp_ip) · 확인: 2026-12-24 · 관련: [pnet](pnet.md), [pnet_remote](pnet_remote.md), [pnet_putvar](pnet_putvar.md), [pnet_getvar](pnet_getvar.md), [tcpip](tcpip.md)</sub>
