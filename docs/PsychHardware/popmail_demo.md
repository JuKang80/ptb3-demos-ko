# popmail_demo — POP 메일 서버에서 메일 머리글 읽기 데모

> 📘 원문 번역본: [popmail_demo — 원문 충실 번역](../../docs-full-ko/PsychHardware/popmail_demo.md)

`pnet`/`tcpip` 네트워크 함수를 이용해 POP3 메일 서버에 접속하여 메일을 삭제하지 않고 각 메일의 앞부분 줄들을 읽어 출력하는 데모 스크립트입니다.

## 자주 쓰는 예시

```matlab
popmail_demo('pop.example.com', 'username', 'password');
popmail_demo;  % 인자 생략 시 접속 정보를 대화식으로 입력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `site` | POP 메일 서버 호스트 주소 문자열 | 실행 시 대화식 프롬프트 입력 |
| `user` | 메일 계정 사용자 이름 | 실행 시 대화식 프롬프트 입력 |
| `password` | 메일 계정 비밀번호 | 실행 시 대화식 프롬프트 입력 |

## 주의할 점

- 서버의 메일을 삭제하지 않고 읽기 전용으로 각 메시지의 첫 줄들을 출력하는 평문 POP 프로토콜 예제입니다.

---
<sub>출처: [psychtoolbox.org/docs/popmail_demo](https://psychtoolbox.org/docs/popmail_demo) · 확인: 2026-12-24 · 관련: [tcp_udp_ip](tcp_udp_ip.md), [pnet](pnet.md), [webget_demo](webget_demo.md)</sub>
