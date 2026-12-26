# tcpip_sendvar — MATLAB 변수 보내기 (원문 설명 복사 오류로 보임)

- 원문: https://psychtoolbox.org/docs/tcpip_sendvar
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
ret = tcpip_sendvar(ip_fid,var)
```

ip_fid는 tcpip 채널의 파일 id이고, var는 보낼 변수이며, ret는 반환값이에요.
[역주] ret 값의 의미는 원문에 없어 미확인이에요.

원문 본문은 "Get a file over network with tcpip. Using a own protocol for this system. se tcpip_sendfile()"라고 적어요. 즉 tcpip으로 네트워크를 통해 파일을 받는다는 설명이에요.
[역주] 이 설명은 tcpip_getfile 페이지와 같아서, 변수 보내기 함수 설명으로는 복사 오류로 보여요. tcpip 개요 목록은 tcpip_sendvar를 "Send matlab variable", 즉 MATLAB 변수를 보낸다고 설명해요. 받는 쪽 함수 이름은 원문에 없어 미확인이에요.
[역주] a own은 an own의 문법 오류로, se는 see의 오타로 보여요.
