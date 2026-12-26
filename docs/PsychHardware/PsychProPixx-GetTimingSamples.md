# PsychProPixx('GetTimingSamples') — Flip 타임스탬프 가져오기

- 원문: https://psychtoolbox.org/docs/PsychProPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`samples = PsychProPixx('GetTimingSamples');`

Flip 타임스탬프를 벡터 `samples`로 반환해요. flipmode에 따라, 모든 제시의 모든 샘플이 반환되거나(Linux의 flipmode 2), 가장 최근 샘플 최대 1200개가 반환돼요(모든 운영체제의 flipmode 0 또는 1).
[역주] 원문은 여기서 flipmethod가 아닌 flipmode라고 적어요. 'SetupFastDisplayMode' 항목의 flipmethod와 같은 것을 가리키는지는 문맥상 그렇게 보이지만 원문 표기는 달라요.
