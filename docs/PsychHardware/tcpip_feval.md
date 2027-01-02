# tcpip_feval — 원격 기계에서 함수 실행 요청 보내기

> 📘 원문 번역본: [tcpip_feval — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_feval.md)

- 원문: https://psychtoolbox.org/docs/tcpip_feval
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
tcpip_feval(ip_fid,no_ret_args,'fun_name',arg1,arg2,...)
```

원격 "feval"이에요. 서버에 인자와 함께 'fun_name'을 실행해 달라는 요청을 보내요.

no_ret_args는 반환 인자 개수를 지정해요. 반환 인자가 0보다 많으면 나중에 tcpip_feval_end로 받아요.
[역주] 원문은 "more then 0"이라고 적어요. then은 than의 오타로 보여요. tcpip 개요 목록은 이 함수를 "Remote/paralell feval"이라고 적는데, paralell은 parallel의 오타로 보여요.
