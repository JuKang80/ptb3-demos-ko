# pnet_putvar — pnet 연결로 MATLAB 변수 보내기

> 📘 원문 번역본: [pnet_putvar — 원문 충실 번역](../../docs-full-ko/PsychHardware/pnet_putvar.md)

- 원문: https://psychtoolbox.org/docs/pnet_putvar
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
pnet_putvar(con,variable1,variable2...)
```

어떤 타입의 matlab 변수든 PNET 연결로 보내요. TCP 연결로 matlab 변수를 보내며, 변수는 PNET_GETVAR로 받아야 해요. 원문은 "The variablea must be recived with PNET_GETVAR"라고 적어요.
[역주] variablea는 variables, recived는 received의 오타예요. 변수들이 UDP 패킷 하나에 들어가면 UDP 패킷으로도 쓸 수 있어요. 원문은 "Se also: PNET_GETVAR, PNET, PNET_REMOTE"라고 적어요.
[역주] Se는 See의 오타로 보여요.
