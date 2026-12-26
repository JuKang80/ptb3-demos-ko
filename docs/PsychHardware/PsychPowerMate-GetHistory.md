# PsychPowerMate('GetHistory') — 기록 가져오기 (Linux 전용)

- 원문: https://psychtoolbox.org/docs/PsychPowerMate
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`history = PsychPowerMate('GetHistory', handle);`

현재 기록된 노브 누름과 노브 움직임 기록을 가져와요. `history`는 기록된 이벤트 n개에 대해 n개 열을 가진 4×n 행렬이에요. 1행은 노브 위치, 2행은 노브 버튼 상태(0 = 놓임, 1 = 눌림), 3행은 해당 요소의 `GetSecs` 타임스탬프예요. 4행은 해당 열이 노브 누름·놓임(0)인지 노브 움직임(1)인지를 알려줘요.
