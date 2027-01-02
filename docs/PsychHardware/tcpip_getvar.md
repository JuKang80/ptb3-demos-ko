# tcpip_getvar — MATLAB 변수 받기 (원문 설명 복사 오류로 보임)

> 📘 원문 번역본: [tcpip_getvar — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_getvar.md)

- 원문: https://psychtoolbox.org/docs/tcpip_getvar
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
ret = tcpip_getvar(ip_fid)
```

ip_fid는 tcpip 채널의 파일 id이고, ret는 반환할 변수예요.

원문 본문은 "Get a file over network with tcpip. Using a own protocol for this system. se tcpip_sendvar()"라고 적어요. 즉 tcpip으로 네트워크를 통해 파일을 받고, 이 시스템 전용 프로토콜을 쓴다는 설명이에요.
[역주] tcpip 개요 목록은 tcpip_getvar를 "Get matlab variable", 즉 MATLAB 변수를 받는다고 설명해요. 본문의 "파일 받기" 설명은 tcpip_getfile 쪽 설명이 복사된 것으로 보여요. a own은 an own의 문법 오류로, se는 see의 오타로 보여요.
