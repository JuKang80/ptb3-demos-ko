# udp_send_demo — UDP 패킷으로 double 수열 전송 데모

MATLAB 수식 문자열을 평가해 생성한 숫자 배열(`double` 수열 등)을 네트워크 바이트 순서의 UDP 패킷으로 로컬 또는 원격 호스트에 전송하는 데모 스크립트입니다.

## 자주 쓰는 예시

```matlab
udp_send_demo;  % 기본값 sin(0:0.1:6)을 localhost:3333으로 전송
udp_send_demo('sin(0:0.1:50)./(0:0.1:50)', '127.0.0.1', 33333);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `function_string` | 평가하여 전송할 수열을 생성하는 MATLAB 식 문자열 | `'sin(0:0.1:6)'` |
| `hostname` | UDP 패킷을 보낼 목적지 호스트 이름 또는 IP 주소 | `'localhost'` |
| `portnumber` | 목적지 UDP 포트 번호 | `3333` |

## 주의할 점

- 수신 측에서 `udp_plotter_demo`를 동일 포트로 먼저 실행해 두면 전송한 수열이 즉시 그래프로 그려집니다.

---
<sub>출처: [psychtoolbox.org/docs/udp_send_demo](https://psychtoolbox.org/docs/udp_send_demo) · 확인: 2026-12-24 · 관련: [udp_plotter_demo](udp_plotter_demo.md), [pnet](pnet.md), [tcp_udp_ip](tcp_udp_ip.md)</sub>
