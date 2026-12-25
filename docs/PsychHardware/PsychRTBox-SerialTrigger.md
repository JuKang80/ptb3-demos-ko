# PsychRTBox('SerialTrigger') — 시리얼 포트 소프트웨어 트리거 전송

- 원문: https://psychtoolbox.org/docs/PsychRTBox (메인 페이지 하위 명령 설명)
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

`sendTime = PsychRTBox('SerialTrigger' [, handle]);`

시리얼 포트 연결로 소프트웨어로 만든 트리거를 박스에 보내요. 이 트리거는 'serial' 종류 이벤트로 기록돼요. 응답 구간 안에서 첫 트리거를 기준으로 한 상대 타임스탬프는 `PsychRTBox('serial', ...)` 명령으로 조회할 수 있어요.

[역주] 원문의 "a event"는 an event의 문법 오류예요. `sendTime`의 시간 기준은 원문에 적혀 있지 않아 미확인이에요.
