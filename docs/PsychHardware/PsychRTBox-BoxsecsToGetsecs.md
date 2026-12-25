# PsychRTBox('BoxsecsToGetsecs') — 박스 시간을 GetSecs 시간으로 변환

- 원문: https://psychtoolbox.org/docs/PsychRTBox (메인 페이지 하위 명령 설명)
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

`[GetSecs, Stddev] = PsychRTBox('BoxsecsToGetsecs' [, handle], boxTimes);`

원본 박스 타임스탬프 벡터 `boxTimes`를 호스트 시계 GetSecs 타임스탬프 벡터로 사후 매핑해요. 가능하면 오차 척도도 `Stddev`에 함께 돌려줘요.

이 방법은 박스 시계 시간 기준으로 표현된 이벤트 타임스탬프를 Psychtoolbox GetSecs 호스트 시계 시간 기준으로 바꾸는 데 쓸 수 있어요. 실험 세션 전체에 걸쳐 모은 모든 타이밍 정보를 바탕으로 최적 매핑 함수를 계산하므로, 매핑 정확도가 가장 높다는 장점이 있어요. 단점은 실험 세션 끝에 불러야 의미 있는 결과를 준다는 점이라, 모은 타임스탬프를 이 함수의 입력에 맞는 형식으로 관리해야 해요.
