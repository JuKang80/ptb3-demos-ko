# CedrusResponseBox('ReadInputLines') — 입력 라인 상태 읽기

- 원문: https://psychtoolbox.org/docs/CedrusResponseBox
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`inputLines = CedrusResponseBox('ReadInputLines', handle)`

커넥터 입력 라인의 현재 상태를 읽어요. 각 원소가 입력 라인 하나에 대응하는 8개 원소 벡터를 반환하고, 1은 활성, 0은 비활성이에요. 이는 XiD 명령 'ar'에 대응해요.

[역주] 원문은 이 프로토콜을 앞부분에서는 XID, 이 항목에서는 XiD로 표기해요.

조회를 수행하기 전에 큐에 대기 중인 이벤트를 자동으로 전부 버려요.

이 명령은 커넥터가 `'GeneralPurpose'`로 설정됐을 때만 유효해요.
