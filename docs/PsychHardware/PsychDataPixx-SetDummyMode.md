# PsychDataPixx('SetDummyMode') — 더미 모드 전환

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`oldmode = PsychDataPixx('SetDummyMode' [, mode]);`

`mode`를 1로 두면 드라이버를 더미 모드로 바꿔요. 더미 모드에서는 DataPixx 장치가 연결되지 않아도 코드가 대체로 동작해요. 장치에 접근할 수 없을 때 기본 디버깅에 유용하고, 시뮬레이션된 장치는 초기 코드 개발에 충분할 만큼 그럴듯한 값을 반환해요.

`mode` 설정 0은 정상 동작 모드를 켜요. 원문은 이 대목을 "enabled normal mode"라고 적어요.

[역주] enables 같은 현재형이 자연스러운데 원문은 enabled로 적혀 있어요.

제대로 동작하려면 다른 어떤 명령보다 먼저 이 명령을 호출해야 해요.
