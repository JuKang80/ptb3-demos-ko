# tcpip_readln — 개행으로 끝나는 한 줄 읽기

> 📘 원문 번역본: [tcpip_readln — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_readln.md)

- 원문: https://psychtoolbox.org/docs/tcpip_readln
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[str,ok]=tcpip_readln(fid,len)
```

fid는 파일 id이고, len은 읽을 최대 길이예요.

개행 문자(LF)로 끝나는 문자 한 줄을 읽어요. 원문은 "line of charters"라고 적어요.
[역주] characters의 오타예요.

지금 LF까지의 완전한 줄이 없으면 빈 문자열이 반환돼요. 원문은 "If the a full line (until LF) isn available"이라고 적어요.
[역주] the a와 isn은 문법 오류로 보여요. CR과 LF 문자는 문자열에 반환되지 않아요.

완전한 줄을 받았으면 ok가 1로 설정돼 반환돼요. 원문은 "whas recived"라고 적어요.
[역주] was received의 오타예요. ok가 1이 아닐 때의 값은 원문에 없어 미확인이에요.
