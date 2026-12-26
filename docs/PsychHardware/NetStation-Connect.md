# NetStation('Connect') — NetStation 호스트 연결

- 원문: https://psychtoolbox.org/docs/NetStation
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

일반 구문은 `[status, errormsg] = NetStation('command', …)`예요. status가 0이면 명령이 성공적으로 실행된 것이고, 그렇지 않으면 문자열 "errormsg"에서 오류 메시지를 보세요.

[역주] 원문의 "succesfully"는 successfully의 오타예요.

`NetStation('Connect', host [, port])`

NetStation 호스트 컴퓨터와 TCP/IP 연결을 수립해요. "host"는 문자열 호스트 이름이에요(예: 'anything.com'이나 '187.14.176.12'). "port"는 사용할 이더넷 포트이고 기본값은 55513이에요.
