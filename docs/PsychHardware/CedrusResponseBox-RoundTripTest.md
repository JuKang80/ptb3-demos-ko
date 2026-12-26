# CedrusResponseBox('RoundTripTest') — 왕복 지연 측정

- 원문: https://psychtoolbox.org/docs/CedrusResponseBox
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`roundtrip = CedrusResponseBox('RoundTripTest', handle)`

박스의 왕복 테스트를 100회 시행해요. 데이터를 PTB와 박스 사이에서 100번 주고받으며 지연을 재고(초 단위, 밀리초 해상도), 모든 표본 벡터를 `roundtrip`으로 반환해 평가와 디버깅에 써요. 측정된 지연은 `GetBaseTimer` 하위 명령의 지연 보정에도 쓰여요. 다만 반응 박스 연결을 열 때 왕복 테스트가 자동으로 수행되므로 이 명령이 필요한 경우는 드물어요.

주의: 이 명령은 조회 전에 큐에 대기 중인 이벤트를 자동으로 전부 버려요.
