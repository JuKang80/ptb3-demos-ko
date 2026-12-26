# PsychDataPixx('ExecuteAtFlipCount') — 지정한 Flip 일련번호에 맞춰 명령 실행

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`PsychDataPixx('ExecuteAtFlipCount', targetFlipCount, commandString);`

"일련번호"가 `targetFlipCount`인 자극 시작 시점을 일으킬 Screen('Flip')이나 Screen('AsyncFlipBegin') 명령에 동기화해서, eval() 함수로 `commandString` 실행을 요청해요. 현재 "일련번호"는 `current = PsychDataPixx('FlipCount');`를 호출해서 물어볼 수 있어요.

빈 `targetFlipCount`를 주면 다음 Flip에서 실행한다는 뜻이에요.

`commandString` 안의 Datapixx 관련 명령은 psync 메커니즘을 써서 다음 시각 자극 시작 시점에 장치에서 실행되도록 예약돼요.

`commandString` 안에 모든 명령이 허용되는 건 아니에요. Screen() 호출이나 OpenGL 명령은 금지돼요. Datapixx를 기다리느라 실행이 막힐 수 있는 Datapixx 명령, 예를 들어 Datapixx('RegWrRd')는 문제가 되고, Datapixx('RegWrPixelSync')와 Datapixx('RegWrRdPixelSync') 호출은 엄격히 금지돼요.

이 함수는 주로 다른 상위 수준 DataPixxToolbox 함수가, 예를 들어 입출력(소리, 디지털, 아날로그) 동작과 스케줄을 시각 자극 갱신에 동기화하려고 써요.
