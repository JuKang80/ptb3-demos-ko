# tcpip_feval_end — 원격 feval 반환 인자 받기

> 📘 원문 번역본: [tcpip_feval_end — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_feval_end.md)

- 원문: https://psychtoolbox.org/docs/tcpip_feval_end
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[arg1,arg2,...]=tcpip_feval_end(ip_fid)
```

원격 feval에서 반환 인자를 받아요. tcpip_feval(...)을 호출할 때 지정한 개수만큼 인자를 받아야 해요. 인자를 0개로 지정했으면 이 함수를 아예 호출하지 말라고 해요.
[역주] 원문은 "dont"라고 적어요. don't의 오타로 보여요.
