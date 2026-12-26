# PsychDataPixx('FastBoxsecsToGetsecs') — Datapixx 시간을 GetSecs 시간으로 빠르게 변환

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`tgetsecs = PsychDataPixx('FastBoxsecsToGetsecs', t);`

Datapixx 시계 시간으로 주어진 타임스탬프 `t`를 Psychtoolbox GetSecs 시간으로 바꿔서 `tgetsecs`로 반환해요. 이 변환은 PsychDataPixx('GetPreciseTime')를 자주 호출할 때만 정확해요. 더 정확한 재매핑이 필요하면 대신 아래 PsychDataPixx('BoxsecsToGetsecs', t)를 쓰라고 안내하는데, 그쪽은 실행에 시간이 더 걸려요.
