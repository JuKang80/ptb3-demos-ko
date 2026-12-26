# PsychDataPixx('RequestPsyncedUpdate') — 다음 자극 시작 시점에 맞춘 레지스터 갱신 요청

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`PsychDataPixx('RequestPsyncedUpdate');`

Screen('Flip')이나 Screen('AsyncFlipBegin')이 일으키는 다음 시각 자극 시작 시점에 동기화해서 DataPixx 레지스터 블록 갱신을 요청해요. 다음 Flip에서 필요한 PSYNC 픽셀 시퀀스를 내보내고, 그 PSYNC 토큰을 받으면 보류 중인 설정을 전부 적용하라고 장치에 알려요. 원문은 필요한을 "neccessary"라고 적어요.

[역주] necessary의 오타예요.
