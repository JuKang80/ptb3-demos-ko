# tcpip_servopen — 차단형 TCPIP 서버 소켓 열기 (구식)

- 원문: https://psychtoolbox.org/docs/tcpip_servopen
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
fid = tcpip_servopen(port)
```

차단형(blocking) TCPIP 서버 소켓을 열어요. port는 열 소켓의 포트 번호이고, fid는 성공하면 반환되는 소켓 핸들이며, 실패하면 -1이에요.
[역주] 원문은 "retuned handle"이라고 적어요. retuned는 returned의 오타로 보여요.

이 함수는 구식이에요. TCPIP_SERVSOCKET과 TCPIP_LISTEN으로 대체됐고, 하위 호환성용으로만 들어 있어요. 요청한 포트 번호로 TCPIP 서버 소켓을 열고, 클라이언트 소켓이 연결을 맺을 때까지 차단하며 기다린 뒤에야 fid를 반환해요.

원문 예시는 포트 4444에서 연결을 기다렸다가, 연결되면 메시지를 보내고 닫는 흐름이에요.
[역주] 예시 코드는 `if fid = -1`이라고 적어요. MATLAB 비교 연산자로는 `==`가 맞아 보여요. 같이 보기에는 "TCPIP_SERVSPCKET"이라고 적혀 있는데, TCPIP_SERVSOCKET의 오타로 보여요.
