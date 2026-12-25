# udp_plotter_demo — UDP 패킷을 받아 그래프로 그리는 데모

- 원문: https://psychtoolbox.org/docs/udp_plotter_demo
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

그림 창(figure)을 열고 그릴 UDP 패킷을 기다리기 시작해요. 원문은 "listen for UDP packages to plot"이라고 적어요.
[역주] packages는 packets의 오표기로 보여요.

```matlab
UDP_PLOTTER_DEMO
UDP_PLOTTER_DEMO localport
```

UDP 패킷을 기다리는(기본 포트 3333) 데모 스크립트로, PLOT으로 패킷 안 double 수열을 표시해요. 원문은 "listen for a UDP packet ... uses PLOT to dplay the sequence of doubles"라고 적어요.
[역주] dplay는 display의 오타로 보여요. 저작권 표기는 (C) 2002 Peter Rydesaeter예요.
