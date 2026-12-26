# tcpip_status — tcpip 연결 상태값 반환

- 원문: https://psychtoolbox.org/docs/tcpip_status
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (상태값 전부 포함)

```matlab
status=tcpip_status(fid)
```

tcpip 연결의 상태값을 반환해요. 주로 연결이 끊겼는지 감지하고 싶을 때 유용해요. 원문은 "usefull", "whant"라고 적어요.
[역주] useful, want의 오타예요. 원문은 "(return value 0)"이라고도 적어요.
[역주] 끊긴 연결의 반환값이 0이라는 뜻으로 보이지만, 괄호 안 표기의 정확한 의미는 미확인이에요.

## 가능한 상태값

- TCPIP_NOCONNECT 0: 연결되지 않았어요. 끊겼을 수 있어요. 닫으라고 해요.
- TCPIP_SERVSOCKET 1: 연결을 기다리는 서버 소켓이에요.
- TCPIP_STDIO 5: 파일에 연결됐어요(구현되지 않음).
- TCPIP_CLIENT 10: 클라이언트로 연결됐어요. tcpip_open을 썼어요.
- TCPIP_SERVER 12: 서버로 연결됐어요. tcpip_servopen이나 tcpip_listen을 썼어요.
