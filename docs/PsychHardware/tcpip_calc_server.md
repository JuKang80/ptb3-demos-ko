# tcpip_calc_server — 원격 feval 요청 대기 계산 서버

> 📘 원문 번역본: [tcpip_calc_server — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_calc_server.md)

TCP 포트 `26789`에서 원격 MATLAB 클라이언트의 `tcpip_feval` 호출을 대기하고 내부적으로 `tcpip_feval_server`를 통해 실행·응답하는 독립 서버 스크립트입니다.

## 자주 쓰는 예시

```matlab
% 원격 계산 서버 시작 (포트 26789 수신 대기)
tcpip_calc_server;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 고정 포트 `26789`에서 원격 `tcpip_feval` 요청을 수신·처리하는 서버 스크립트 | — |

## 주의할 점

- 클라이언트에서는 `tcpip_open`으로 포트 `26789`에 접속한 뒤 `tcpip_feval`과 `tcpip_feval_end`로 원격 함수를 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_calc_server](https://psychtoolbox.org/docs/tcpip_calc_server) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_feval_server](tcpip_feval_server.md), [tcpip_feval](tcpip_feval.md)</sub>
