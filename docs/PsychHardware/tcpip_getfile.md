# tcpip_getfile — tcpip으로 파일 받아 저장하기

> 📘 원문 번역본: [tcpip_getfile — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_getfile.md)

- 원문: https://psychtoolbox.org/docs/tcpip_getfile
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
ret = tcpip_getfile(ip_fid,name)
```

ip_fid는 tcpip 채널의 파일 id이고, name은 저장할 파일 이름이며, ret는 반환값이에요.
[역주] ret 값의 의미는 원문에 없어 미확인이에요.

tcpip으로 네트워크를 통해 파일을 받아요. 이 시스템용 자체 프로토콜을 쓴다고 해요. 원문은 "Using a own protocol for this system. se tcpip_sendfile()"이라고 적어요.
[역주] a own은 an own의 문법 오류로, se는 see의 오타로 보여요. 보내는 쪽은 tcpip_sendfile이에요.
