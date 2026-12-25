# PsychRTBox('TTLWidth') — TTL 펄스 폭 조회·설정

- 원문: https://psychtoolbox.org/docs/PsychRTBox (메인 페이지 하위 명령 설명)
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

`[oldValue] = PsychRTBox('TTLWidth' [, handle][, widthSecs]);`

TTL 펄스 폭을 초 단위로 조회하거나 설정해요. 장치를 열었을 때 기본 폭은 0.97e-3초예요. 실제 폭에는 작은 변동이 있을 수 있어요. 지원 범위는 0.14e-3초부터 35e-3초까지이고, 무한 폭 `inf`도 지원해요. 무한 폭이면 다음 `PsychRTBox('TTL')` 명령(예: `PsychRTBox('TTL',0)`)으로 바꿀 때까지 TTL이 유지돼요.

[역주] 원문은 기본값 0.97e-3초를 "97 microseconds"라고 적었지만 0.97e-3초는 970마이크로초예요. 숫자 쪽이 맞는지는 미확인으로 남겨요.

이 함수는 EEG 이벤트 코드 포트를 지원하는 v3.0 이후 RTBox에서만 지원해요. 버전 5.0 미만에서는 DB-25 17~24번 핀의 TTL 폭을 박스 내부 가변저항(potentiometer)이 정하고, 버전 5 이상에서는 그 폭도 `TTLWidth` 명령으로 정해요.
