# ResponsePixx('StartAtFlip') — Flip에 맞춰 반응 수집 시작 예약

- 원문: https://psychtoolbox.org/docs/ResponsePixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`ResponsePixx('StartAtFlip' [, flipCount=next][, clearLog=0][, buttonLightState][, buttonLightIntensity]);`

앞으로 올 Screen('Flip')이나 Screen('AsyncFlipBegin') 명령의 시각 자극 시작 시점에 맞춰 반응 수집 시작을 예약해요.

첫 번째 선택 인자 `flipCount`를 빼면 모든 매개변수가 ResponsePixx('StartNow', ...)와 같아요. `flipCount`는 어느 Screen('Flip')에서 수집을 시작할지 정해요. 생략하거나 0 또는 []로 설정하면 다음 Flip 명령에서 수집을 시작하고, 아니면 지정한 `flipCount`의 Flip 명령에서 시작해요. 현재 flipCount는 PsychDatapixx('FlipCount')로 조회할 수 있다고 원문은 적어요.
[역주] PsychDataPixx의 표기 차이로 보여요.

예를 들어 `flipCount = PsychDatapixx('FlipCount') + 10;`으로 설정하면 지금부터 열 번째 Flip 명령 호출에서 수집을 시작해요. 원문은 열 번째를 "10'th"라고 적어요.
[역주] 10th가 맞는 표기예요.

이 함수는 시작 타임스탬프를 반환하지 않아요. 수집이 미래에 일어나므로 타임스탬프도 그때에야 얻을 수 있기 때문이에요.
