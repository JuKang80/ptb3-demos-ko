# ResponsePixx('GetButtons') — 버튼 상태 즉시 조회

- 원문: https://psychtoolbox.org/docs/ResponsePixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`[buttonStates, boxTimeSecs, getsecsTimeSecs] = ResponsePixx('GetButtons');`

반응 박스의 버튼 상태를 즉시 조회해요. 현재 상태를 `buttonStates`로 반환하고, 조회 시점의 박스 시간 타임스탬프와 GetSecs 시간 타임스탬프를 각각 `boxTimeSecs`와 `getsecsTimeSecs`로 반환해요.

[역주] 원문은 `buttonStates`의 형태(버튼 수와의 관계, 눌림·놓임 인코딩)를 이 항목에서 적지 않아 미확인이에요. 'GetLoggedResponses' 항목의 인코딩과 같은지는 원문에서 확인되지 않아요.
