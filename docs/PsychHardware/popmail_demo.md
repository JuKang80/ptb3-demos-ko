# popmail_demo — POP 메일 서버에서 메일 읽는 데모

> 📘 원문 번역본: [popmail_demo — 원문 충실 번역](../../docs-full-ko/PsychHardware/popmail_demo.md)

- 원문: https://psychtoolbox.org/docs/popmail_demo
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

pop 메일 서버에서 메일을 읽는(삭제하지 않는) 데모예요. 각 메일의 첫 줄들이 출력돼요. 원문은 "Demo that read mail"이라고 적어요.
[역주] reads가 자연스러운 표기예요.

```matlab
popmail_demo(site,user,password)
popmail_demo site user password
popmail_demo
```

마지막 경우에는 입력 파라미터를 물어봐요. 원문은 "you will be asked for intput parameters"라고 적어요.
[역주] intput은 input의 오타예요.
