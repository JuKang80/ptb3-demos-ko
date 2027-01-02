# tcpip_listen — 열린 소켓에서 연결 듣기

> 📘 원문 번역본: [tcpip_listen — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_listen.md)

- 원문: https://psychtoolbox.org/docs/tcpip_listen
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
TCPIP_LISTEN(socket)
```

열린 소켓에서 연결을 들어요. 소켓은 먼저 TCPIP_SERVSOCKET으로 열어야 하고, 소켓과 연결 모두 TCPIP_CLOSE()로 닫아요. 기다리는 연결이 있으면 그 연결의 핸들을, 없으면 -1을 반환해요.
[역주] 원문은 "Listning for connetions", "This frunction returns a hander to connection if ther is one waiting"이라고 적어요. Listning은 Listening, connetions은 connections, frunction은 function, hander는 handler, ther는 there의 오타로 보여요.
