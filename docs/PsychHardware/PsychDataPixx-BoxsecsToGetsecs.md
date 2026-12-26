# PsychDataPixx('BoxsecsToGetsecs') — Datapixx 타임스탬프를 GetSecs로 정밀 재매핑

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`[tgetsecs, sd, ratio] = PsychDataPixx('BoxsecsToGetsecs', t);`

Datapixx 타임스탬프 벡터 `t`, 즉 Datapixx 시계 시간으로 표현된 타임스탬프들을 Psychtoolbox GetSecs 타임스탬프 `tgetsecs`로 재매핑해요. 재매핑 정확도를 나타내는 값도 반환해요.

장치가 아직 열려 있는 동안 호출해야 해요. PsychDataPixx('GetTimestampLog', 1)과 같은 보정 절차를 수행하고, 쉽게 최대 1초까지 걸릴 수 있어요.

재매핑은 Psychtoolbox GetSecs 시계와 DataPixx 시계 양쪽에서 수집한 타임스탬프 샘플 집합에 변환 함수를 맞추는 방식으로 해요. 가장 잘 맞는 함수를 써서 `t`의 Datapixx 타임스탬프를 PTB 타임스탬프 `tgetsecs`로 바꿔요. `sd`는 맞춤 오차에 대한 최적 맞춤 함수의 표준편차예요. `ratio`는 호스트 시계와 Datapixx 시계 사이의 시계 속도 차이 추정치예요.
