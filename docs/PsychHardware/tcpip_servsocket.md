# tcpip_servsocket — 듣기 소켓 만들기

- 원문: https://psychtoolbox.org/docs/tcpip_servsocket
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
TCPIP_SERVSOCKET(port)
```

듣기(listening) 소켓을 만들어요. TCPIP_LISTEN과 함께 쓸 수 있는 핸들을 반환하고, 그 핸들로 이 소켓에 붙는 각 클라이언트 연결을 받아요. 성공하면 듣기 소켓 핸들을, 아니면 -1을 반환해요.
[역주] 원문은 "Creates an listning socket", "This runction returns handler to listning socket if successfull"이라고 적어요. listning은 listening, runction은 function, successfull은 successful의 오타로 보여요. 호출 구문에는 반환값 대입이 적혀 있지 않아요.
