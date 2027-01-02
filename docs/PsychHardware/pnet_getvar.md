# pnet_getvar — pnet으로 MATLAB 변수 받기

> 📘 원문 번역본: [pnet_getvar — 원문 충실 번역](../../docs-full-ko/PsychHardware/pnet_getvar.md)

- 원문: https://psychtoolbox.org/docs/pnet_getvar
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[variable1, variable2,...]=pnet_getvar(con)
```

숫자·셀·구조체·객체 배열 등 어떤 matlab 변수든 pnet에서 받아요. PNET_PUTVAR로 보낸 matlab 변수를 TCP 연결로 받으며, 이 변수 전송은 자체 비표준 프로토콜을 써요. 변수들이 UDP 패킷 하나에 들어가면 UDP 패킷으로도 쓸 수 있어요. 원문은 "Se also: PNET_PUTVAR, PNET, PNET_REMOTE"라고 적어요.
[역주] Se는 See의 오타로 보여요.
