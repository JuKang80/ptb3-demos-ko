# PsychPowerMate('Get') — 버튼·다이얼 위치 폴링

- 원문: https://psychtoolbox.org/docs/PsychPowerMate
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`[button, dialPos] = PsychPowerMate('Get', handle);`

`handle`로 지정한 PowerMate를 폴링해서 버튼 상태 `button`(1 = 눌림, 0 = 놓임)과 회전 노브인 다이얼의 현재 위치 `dialPos`를 반환해요. 노브에는 정해진 0 위치가 없어 한 방향으로 끝없이 돌릴 수 있어요. 한 방향으로 돌리면 `dialPos`가 늘고, 반대 방향으로 돌리면 줄어요. 위치 보고의 정확도와 해상도는 메인 페이지 위쪽 설명을 참고하세요.
