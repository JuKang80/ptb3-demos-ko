# PsychRTBox('Disable') — 이벤트 종류 감지·보고 끄기

- 원문: https://psychtoolbox.org/docs/PsychRTBox (메인 페이지 하위 명령 설명)
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

`oldeventspec = PsychRTBox('Disable' [, handle] [, eventspec]);`

박스 `handle`에서 지정한 종류의 이벤트 `eventspec` 감지와 보고를 꺼요. 기본값으로는 반응 박스의 가장 흔한 용도인 푸시버튼 누름 보고만 켜져 있어요.

인자 설명은 'Enable' 호출 도움말을 보라고 원문이 안내해요. 즉 `eventspec`에는 `'press'`, `'release'`, `'pulse'`, `'light'`, `'tr'`, `'all'` 같은 이름이 들어가요. `eventspec` 없이 불렀을 때의 동작과 반환값 `oldeventspec`의 정확한 형식은 원문이 따로 적지 않아 미확인으로 남겨요.
