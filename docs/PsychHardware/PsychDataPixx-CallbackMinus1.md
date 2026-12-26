# PsychDataPixx(-1) — PSYNC된 RegWrRd 즉시 전송 콜백

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`PsychDataPixx(-1);`

내부 명령인 PTB 콜백이에요. PSYNC가 대기 중이면 PSYNC된 RegWrRd 명령을 드라이버에 즉시 보내라고 요청해요. 그렇지 않으면 아무 동작도 하지 않아요(noop).
