# PsychDataPixx('GetLastOnsetTimestamp') — 마지막 기록 Flip 타임스탬프 조회

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`[boxTime, getsecsTime, flipCount, currentFlipcount] = PsychDataPixx('GetLastOnsetTimestamp');`

마지막으로 기록한 "Flip"과 관련된 시각 자극 시작 시점 타임스탬프를 가져와요. 이 호출은 Flip 명령이 끝난 뒤, 즉 Screen('Flip')이나 Screen('AsyncFlipCheckEnd') 또는 Screen('AsyncFlipEnd') 호출이 성공한 뒤에만 유효한 값을 반환하고, 'LogOnsetTimestamps' 모드를 0이 아닌 값으로 설정해 타임스탬프 기록을 켠 경우에만 그래요. 원문은 성공한 호출을 "successfull"이라고 적어요.

[역주] successful의 오타예요.

항상 가장 최근에 수집한 타임스탬프를 반환해요.

`boxTime`은 DataPixx 내부 시계로 측정한 자극 시작 시점의 시간(초)이에요. `getsecsTime`은 Psychtoolbox GetSecs 시계로 측정한 자극 시작 시점의 시간(초)이에요. `flipCount`는 반환된 타임스탬프가 가리키는 Screen flip 명령의 "일련번호"예요. `currentFlipcount`는 가장 최근 Screen flip 명령의 "일련번호"예요.

시계를 다시 동기화하려고 PsychDataPixx('GetPreciseTime')를 자주 호출하지 않으면 `getsecsTime` 계산이 부정확해져요. GetSecs 방식 타임스탬프를 가져오는 더 정확한 방법은 세션 끝에 PsychDataPixx('GetTimestampLog', 1) 함수로 기록된 타임스탬프를 전부 가져와 고정밀 재매핑을 적용하는 거예요.
