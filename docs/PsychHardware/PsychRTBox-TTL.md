# PsychRTBox('TTL') — DB-25 포트로 TTL 이벤트 코드 전송

- 원문: https://psychtoolbox.org/docs/PsychRTBox (메인 페이지 하위 명령 설명)
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

`[timeSent, confidence] = PsychRTBox('TTL' [, handle] [, eventCode=1]);`

DB-25 포트로 TTL을 보내요. 8번 핀이 비트 0이에요. 두 번째 입력인 이벤트 코드 `eventCode`는 생략하면 기본값 1이고, 박스 버전 5 미만에서는 4비트(0~15), 이후 버전에서는 8비트(0~255)예요. `'0011'` 같은 동등한 이진 문자열도 쓸 수 있어요.

선택 반환값 `timeSent`는 TTL 갱신이 수행된 시각이고, `confidence`는 `timeSent` 불확실성의 상한이에요. TTL 펄스의 폭(지속 시간)은 `PsychRTBox('TTLWidth')` 명령으로 정해요.

이 함수는 EEG 이벤트 코드를 지원하는 v3.0 이후 RTBox에서만 지원해요.
