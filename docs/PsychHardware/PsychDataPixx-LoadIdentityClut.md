# PsychDataPixx('LoadIdentityClut') — 다음 자극 시작 시점에 항등 CLUT 올리기

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`PsychDataPixx('LoadIdentityClut', win);`

다음 자극 시작 시점, 즉 창 `win`에 대한 다음 Flip 명령 시점에 장치에 항등 CLUT(identity CLUT)를 올려요. 이 흔한 경우를 위한 순수 편의 함수예요. 보통은 다음 Flip 명령 실행 시점에 새 `clut` 표를 올리려고 `Screen('LoadNormalizedGammaTable', win, clut, 2);`를 써요.
