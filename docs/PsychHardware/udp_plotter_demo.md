# udp_plotter_demo — UDP 패킷의 double 수열 실시간 그래프 데모

MATLAB 그림 창(figure)을 열고 지정한 로컬 UDP 포트(기본 `3333`)로 들어오는 `double` 수열 패킷을 수신해 `plot`으로 실시간 표시하는 데모 스크립트입니다.

## 자주 쓰는 예시

```matlab
udp_plotter_demo;        % 기본 UDP 포트 3333에서 수신 및 그래프 표시
udp_plotter_demo 33333;  % 사용자 지정 포트 33333에서 수신
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `localport` | UDP 패킷을 수신 대기할 로컬 포트 번호 | `3333` |

## 주의할 점

- 네트워크 바이트 순서의 `double` 수열을 송신하는 짝 데모 `udp_send_demo`와 함께 실행해 UDP 송수신 동작을 확인할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/udp_plotter_demo](https://psychtoolbox.org/docs/udp_plotter_demo) · 확인: 2026-12-24 · 관련: [udp_send_demo](udp_send_demo.md), [pnet](pnet.md), [tcp_udp_ip](tcp_udp_ip.md)</sub>
