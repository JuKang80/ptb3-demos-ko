# Datapixx('DisableDoutDinLoopback') — DOUT에서 DIN으로 내부 루프백 끄기

- 원문: https://psychtoolbox.org/docs/Datapixx-DisableDoutDinLoopback
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('DisableDoutDinLoopback');`

디지털 출력에서 디지털 입력으로 가는 내부 루프백을 꺼요. 디지털 입력에서 읽은 값이 db-25 커넥터의 실제 값을 보고하게 돼요.

[역주] 원문은 커넥터 이름을 소문자 "db-25"로 표기해요. 보통은 "DB-25"로 써요.

예제는 `DatapixxDin*Demo` 파일들을 보세요.

같이 보기: `EnableDoutDinLoopback`, `GetDinStatus`
