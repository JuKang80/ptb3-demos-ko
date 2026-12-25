# udp_send_demo — UDP로 double 수열을 보내는 데모

- 원문: https://psychtoolbox.org/docs/udp_send_demo
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

네트워크 바이트 순서의 double 수열을 로컬 또는 원격 호스트로 보내는 데모예요. 원문은 "sends a squence of doubles"라고 적어요.
[역주] squence는 sequence의 오타예요.

```matlab
UDP_SEND_DEMO
UDP_SEND_DEMO function_string
UDP_SEND_DEMO function_string hostname
UDP_SEND_DEMO function_string hostname portnumber
```

## 기본값

- function_string: 기본값은 sin(0:0.1:6)으로, 평가돼 네트워크 바이트 순서 double 수열(또는 생성된 데이터 타입)로 전송돼요.
- hostname: 기본값은 localhost이며, 패킷을 다른 호스트로 보내려면 어떤 호스트 이름이든 쓸 수 있어요. 원문은 "if you whant to send the packet to an other host"라고 적어요.
[역주] whant는 want의 오타예요.
- portnumber: 기본값은 3333이에요.

udp 패킷을 만들고 숫자로 채워 어떤 호스트·udp 포트로든 전송하는 방법을 보여 주는 게 목적이에요. 원문은 "how a udp packat can be created"라고 적어요.
[역주] packat은 packet의 오타예요. 숫자 패킷을 받아 그리는 udp_plotter_demo와 함께 쓰라고 해요. 원문은 "receives and plott the packets"라고 적어요.
[역주] plott는 plots의 오표기로 보여요.

## 예시

```matlab
udp_send_demo sin(0:0.1:50)./(0:0.1:50) plotterhost 33333
```
