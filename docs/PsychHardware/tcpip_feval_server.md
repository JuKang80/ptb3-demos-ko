# tcpip_feval_server — 연결에서 feval 호출 기다리기

> 📘 원문 번역본: [tcpip_feval_server — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_feval_server.md)

- 원문: https://psychtoolbox.org/docs/tcpip_feval_server
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
tcpip_feval_server(ip_fid)
```

연결에서 "feval" 호출을 기다려요. 클라이언트가 tcpip_feval(...)로 보낸 원격 호출 패킷을 ip_fid에서 들어요.
[역주] 원문은 "packets send from the client"라고 적어요. send는 sent의 오타로 보여요.
