# PsychDataPixx(2) — 버퍼 스왑 완료 뒤 콜백

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`PsychDataPixx(2);`

내부 명령으로, PTB 이미징 파이프라인이 버퍼 스왑(buffer swap)을 성공적으로 마친 뒤 호출하는 콜백이에요. 스왑 카운터 증가와 타임스탬프 기록처럼 필요한 작업을 수행해요. 원문은 성공 대목을 "successfull", 버퍼 스왑을 "bufferswap"이라고 적어요.
[역주] successful의 오타와 buffer swap의 붙임 표기예요.
