# tcpip_open — 원격 호스트로 TCP/IP 클라이언트 연결 열기

> 📘 원문 번역본: [tcpip_open — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_open.md)

지정한 원격 호스트 주소와 포트 번호로 TCP/IP 네트워크 연결을 열고 이후 모든 `tcpip_*` 함수에 전달할 연결 핸들 `fid`를 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
fid = tcpip_open('127.0.0.1', 4444);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `address_string` | 접속할 원격 호스트 이름 또는 IP 주소 문자열 | 필수 |
| `portnumber` | 접속할 원격 TCP 포트 번호 | 필수 |

## 주의할 점

- 반환된 `fid`는 `tcpip_read`, `tcpip_write`, `tcpip_status`, `tcpip_close` 등 모든 연결 제어 함수의 첫 인자로 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_open](https://psychtoolbox.org/docs/tcpip_open) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_close](tcpip_close.md), [tcpip_read](tcpip_read.md), [tcpip_write](tcpip_write.md)</sub>
