# PsychDataPixx('CheckGPUSanity') — GPU 감마 테이블·인코더 온라인 검사

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`rc = PsychDataPixx('CheckGPUSanity', window, xoffset);`

내부 명령이에요. GPU 항등 감마 테이블과 DVI-D 디스플레이 인코더를 온라인으로 검사해요. 잘못된 항등 감마 테이블 문제를 고치려고 시도하고, (공간·시간) 디스플레이 디더링 문제는 적어도 감지하려고 해요.

반환값 rc는 완전히 성공하면 0, 실패하면 0보다 커요.
