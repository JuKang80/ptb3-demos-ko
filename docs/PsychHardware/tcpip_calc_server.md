# tcpip_calc_server — 원격 기계의 feval 호출 기다리기

> 📘 원문 번역본: [tcpip_calc_server — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_calc_server.md)

- 원문: https://psychtoolbox.org/docs/tcpip_calc_server
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
tcpip_calc_server
```

원격 기계에서 오는 "feval" 호출을 기다려요. 포트 26789에서 들어 원격 기계의 tcpip_feval 호출을 처리해요. 이 서버 스크립트는 tcpip_feval_server(...)를 써요.
[역주] 원문은 "remote macine"이라고 적어요. macine은 machine의 오타로 보여요. tcpip 개요 목록은 이 함수를 "Complete tcpip_feval_server includning tcpip_serveropen...."이라고 적는데, includning은 including의 오타로 보이고 tcpip_serveropen은 tcpip_servopen의 표기 차이로 보여요.
