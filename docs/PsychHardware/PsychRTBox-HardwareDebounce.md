# PsychRTBox('HardwareDebounce') — 하드웨어 디바운서 설정 조회·설정

- 원문: https://psychtoolbox.org/docs/PsychRTBox (메인 페이지 하위 명령 설명)
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

`[oldValue] = PsychRTBox('HardwareDebounce' [, handle] [, scanNum]);`

하드웨어 디바운서 설정을 조회하거나 설정해요. 하드웨어는 버튼 상태가 펌웨어 스캔 반복 `scanNum`번 동안 안정적으로 유지될 때만 버튼 이벤트를 유효하다고 봐요. 스캔 구간은 약 67마이크로초예요. `scanNum`의 유효 범위는 1부터 255까지이고, 기본 설정은 16사이클로 디바운스 구간 1.072ms에 해당해요.

드라이버 수준의 소프트웨어 디바운싱은 `PsychRTBox('DebounceInterval')`을 보라고 원문은 안내해요.
