# tcpip_open — 원격 tcp/ip 연결 열기

> 📘 원문 번역본: [tcpip_open — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_open.md)

- 원문: https://psychtoolbox.org/docs/tcpip_open
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
fid = tcpip_open(adress_string,portnumber)
```

원격 tcp/ip 연결을 열어요. tcp ip 네트워크 연결을 연다고 해요.

원문은 인자 이름을 "adress_string"이라고 적어요.
[역주] address의 오타예요. 반환값 fid는 다른 모든 명령에 쓰는 핸들러 번호라고 tcpip 개요가 설명해요. 포트 번호의 기본값은 원문에 없어 미확인이에요.
