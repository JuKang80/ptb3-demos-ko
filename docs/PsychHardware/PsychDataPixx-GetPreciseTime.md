# PsychDataPixx('GetPreciseTime') — 두 시계 대응 관계와 오차 범위 조회

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`[getsecs, boxsecs, confidence] = PsychDataPixx('GetPreciseTime');`

DataPixx 시계와 GetSecs 시계를 둘 다 조회해서, 어떤 GetSecs 시간 `getsecs`가 어떤 Datapixx 시간 `boxsecs`에 대응하는지, 그리고 그 대응이 얼마나 믿을 만한지를 `confidence`로 계산해요. `confidence`는 두 타임스탬프 사이의 오차 범위예요.

이 함수는 두 시계를 암묵적으로 동기화해서, PsychDataPixx('GetLastOnsetTimestamp') 호출에서 얻는 `getsecstime` 값을 더 정확하게 만들어요. 원문은 암묵적으로를 "implicitely"라고 적어요.

[역주] implicitly의 오타예요.

장치를 열 때 한 번 자동으로 호출돼요.
