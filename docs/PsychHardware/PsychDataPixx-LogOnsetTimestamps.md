# PsychDataPixx('LogOnsetTimestamps') — 자극 시작 시점 타임스탬프 기록 모드

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`oldmode = PsychDataPixx('LogOnsetTimestamps', mode);`

현재 타임스탬프 수집 모드를 선택 반환 인자 `oldmode`로 반환하고, `mode` 인자에 따라 새 모드를 설정해요. `mode`는 다음 중 하나예요.

- 0 = 모든 타임스탬프 수집과 기록을 끄기
- 1 = 이 함수 호출 뒤 다음 Screen('Flip') 또는 Screen('AsyncFlipBegin') 명령의 시각 자극 시작 시점 타임스탬프를 기록한 뒤 기록을 다시 멈추기. 한 번만 쓰는 타임스탬프 기능이에요.
- 2 = `mode` 설정을 1이나 0으로 다시 호출할 때까지 모든 Screen('Flip')과 Screen('AsyncFlipBegin') 시각 자극 시작 시점 타임스탬프를 기록하기

타임스탬프 기록은 기본으로 꺼져 있어요(mode == 0). 타임스탬프를 수집하고 기록하는 데 계산 부담이 조금 들기 때문이며, 보통 Flip 명령마다 최대 2~3밀리초의 추가 시간이 들어요.

드라이버는 모든 타임스탬프를 버퍼에 기록하고, 그 버퍼는 뒤에 나오는 타임스탬프 관련 명령으로 읽어낼 수 있어요.
