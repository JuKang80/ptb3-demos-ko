# Datapixx('EnableDoutBacklightPulse') — DOUT15로 백라이트 제어 켜기

- 원문: https://psychtoolbox.org/docs/Datapixx-EnableDoutBacklightPulse
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnableDoutBacklightPulse');`

VIEWPixx 백라이트는 LED 배열로 이뤄져 있어요. 이 명령을 켜면 그 LED들이 DOUT15 상태에 따라 켜지고 꺼져요. DOUT15를 스트로브하는 디지털 출력 스케줄로 마이크로초 정밀도의 제시 지속 시간을 가진 순간노출(tachistoscopic) 자극을 제시할 수 있어요.

예제는 `DatapixxTscopeDemo`를 보세요.

같이 보기: `DisableDoutBacklightPulse`, `GetDoutStatus`
