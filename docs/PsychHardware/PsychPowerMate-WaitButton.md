# PsychPowerMate('WaitButton') — 버튼 누름·놓임 대기

- 원문: https://psychtoolbox.org/docs/PsychPowerMate
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`secs = PsychPowerMate('WaitButton', handle [, waitforbuttonpress=1][, untilTime=inf]);`

`handle`로 지정한 PowerMate의 버튼 누름이나 놓임을 기다리고, 누른 시점의 `GetSecs()` 시간을 `secs`로 반환해요. 선택 인자 `waitforbuttonpress` 플래그가 0이면 버튼 놓임을 기다리고, 그 외에는 버튼 누름을 기다려요. 선택 인자 `untilTime`을 주면 그 시각에 시간 초과되고, 주지 않으면 아무도 버튼을 누르거나 놓지 않는 한 영원히 기다려요.
