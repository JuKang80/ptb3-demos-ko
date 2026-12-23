# GetNTP — NTP 서버 시간 조회

- 원문: https://psychtoolbox.org/docs/GetNTP
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

네트워크 너머 NTP 서버에서 시간을 조회하는, pnet 기반의 아주 단순한 NTP 클라이언트예요.

- `socket = GetNTP('open', 'hostname')` — 먼저 open 명령으로 pnet 소켓을 만들어요.
- `pkg = GetNTP('read', socket[, dbg])` — read 명령은 timestamps, delay, rtt 필드를 가진 구조체를 돌려줘요. pkg.timestamps는 클라이언트 송신 시간, 서버 수신 시간, 서버 송신 시간, 클라이언트 수신 시간을 담은 네 개 타임스탬프 벡터예요. pkg.delay는 NTP 명세가 정한 네트워크 지연, pkg.rtt는 왕복 시간(round-trip time)이에요. dbg가 참이면 NTP 헤더를 완전히 디코딩해 NTP 서버의 기준 타임스탬프까지 구조체에 넣고(디버깅용), 서버 수신·송신 타임스탬프를 사람이 읽을 수 있는 형식으로 콘솔에 출력해요.
- `GetNTP('close', socket)` — 소켓을 닫아요.

인자 검사와 오류 처리는 NetStation 동기화 타이밍을 좋게 하려고 의도적으로 생략했어요. 참고 문헌은 Mills (2006)의 Network Time Protocol Version 4 명세예요. 작성자는 Andreas Widmann(라이프치히 대학교, 2017)이에요.
