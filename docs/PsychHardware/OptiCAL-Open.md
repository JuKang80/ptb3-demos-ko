# OptiCAL('Open') — CRS OptiCAL 휘도계 연결 열기

- 원문: https://psychtoolbox.org/docs/OptiCAL
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌 (OptiCAL 메인 페이지 사용법 기준, 한국어 설명·요약 재구성. 단독 페이지 미확인)

`handle = OptiCAL('Open', port)`

CRS OptiCAL 휘도계(luminance meter)에 IOPort 인터페이스로 연결을 열고, 이후 명령에 쓸 double형 핸들 `handle`을 돌려줘요. `port`는 `/dev/ttyS0` 같은 문자열 형태의 직렬 포트 장치 이름이에요.

원문 주의 사항으로, 직렬 포트에 대한 읽기와 쓰기 권한이 필요해요(Ubuntu에서는 사용자를 dialout 그룹에 추가). USB-직렬 어댑터로는 아직 테스트되지 않았다고 적혀 있어요.

파일 위치는 `Psychtoolbox/PsychHardware/OptiCAL.m`이에요.
