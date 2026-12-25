# Datapixx('EnableDoutButtonSchedules') — 버튼 입력으로 디지털 출력 스케줄 자동 시작

- 원문: https://psychtoolbox.org/docs/Datapixx-EnableDoutButtonSchedules
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

원문 호출 구문은 `Datapixx('EnableDoutButtonSchedules, [mode = 0]');`로 적혀 있어요.
[역주] 따옴표 위치가 어긋난 표기예요. 개요 페이지의 `Datapixx('EnableDoutButtonSchedules' [, mode = 0]);`가 맞는 형태예요.

보통 디지털 출력 스케줄은 `StartDoutSchedule` 호출로 시작해요. 이 명령을 켜면 디지털 입력 중 하나에서 하강 에지(falling edge)가 감지될 때마다 DATAPixx가 디지털 출력 스케줄을 자동으로 시작해요.

버튼 입력 16개(DIN0-DIN15)의 전이는 서로 다른 스케줄 16개를 시작해요. DIN0 전이는 `SetDoutSchedule` 호출에서 지정한 스케줄 버퍼를 쓰고, DIN1-DIN15 전이는 4kB 간격으로 더 높은 주소의 버퍼를 자동으로 써요.

`mode`는 표준 구성에서 0, MRI 구성에서 1로 둬요.

같이 보기: `DisableDoutButtonSchedules`, `GetDoutStatus`
