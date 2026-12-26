# PsychDataPixx('GetTimestampLog') — 기록한 타임스탬프 전체 가져오기

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`log = PsychDataPixx('GetTimestampLog' [, remapPrecise = 0]);`

수집한 시각 자극 시작 시점 타임스탬프 전체 기록을 `log` 변수로 가져와요. `log`는 타임스탬프 n개에 대한 3×n 행렬이고, 열 하나가 자극 시작 시점 하나, 즉 기록된 Screen('Flip') 등 호출 하나를 나타내요.

- `log(1,i)` = Datapixx 내부 시계로 측정한 i번째 타임스탬프예요.
- `log(2,i)` = Psychtoolbox GetSecs 시계로 측정한 i번째 타임스탬프예요.
- `log(3,i)` = i번째 샘플의 Flip 일련번호예요.

선택 파라미터 `remapPrecise`를 1로 설정하면, 반환 행렬 2행의 GetSecs 타임스탬프를 계산하는 데 비용이 큰 보정 절차를 써요. 그렇지 않으면 싸지만 부정확한 재매핑을 해요. 비용이 큰 절차는 최대 1초까지 걸릴 수 있지만, 정확한 타임스탬프를 위해서는 강력히 권장돼요. 자세한 내용은 아래 'BoxsecsToGetsecs' 함수 설명을 보라고 안내해요. 보통 실험 세션 끝에만 호출해요.
