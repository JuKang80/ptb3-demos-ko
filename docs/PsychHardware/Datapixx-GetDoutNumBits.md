# Datapixx('GetDoutNumBits') — 디지털 출력 비트 수 조회

- 원문: https://psychtoolbox.org/docs/Datapixx-GetDoutNumBits
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`doutNumBits = Datapixx('GetDoutNumBits')` — Datapixx의 디지털 출력 비트 수를 돌려줘요. 현재 Datapixx에는 디지털 출력이 24개 있어요. 그중 16개는 정밀 디지털 파형 생성을 위해 최대 1MHz까지 스케줄할 수 있어요. 디지털 출력은 아이트래커나 EEG 같은 외부 자극·데이터 수집 시스템을 정밀하게 트리거하는 데도 쓸 수 있어요.

예제는 `DatapixxDout*Demo` 파일들을 보세요.

같이 보기: `SetDoutValues`, `SetDoutSchedule`
