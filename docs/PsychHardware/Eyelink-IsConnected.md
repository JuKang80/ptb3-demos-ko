# Eyelink('IsConnected') — Eyelink 연결 상태 확인

- 원문: https://psychtoolbox.org/docs/Eyelink-IsConnected
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
status = Eyelink('IsConnected')
```

Eyelink가 (아직) 연결돼 있는지 확인해요.

반환값은 연결돼 있으면 1, 더미 연결이면 -1, 브로드캐스트 연결이면 2, 연결돼 있지 않으면 0이에요.

같이 보기: Initialize
