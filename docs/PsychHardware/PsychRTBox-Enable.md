# PsychRTBox('Enable') — 이벤트 종류 감지·보고 켜기

- 원문: https://psychtoolbox.org/docs/PsychRTBox (메인 페이지 하위 명령 설명)
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

`oldeventspec = PsychRTBox('Enable' [, handle] [, eventspec]);`

박스 `handle`에서 지정한 종류의 이벤트 `eventspec` 감지와 보고를 켜요. 기본값으로는 반응 박스의 가장 흔한 용도인 푸시버튼 누름 보고만 켜져 있어요.

`eventspec` 이름 문자열로 쓸 수 있는 값은 다음과 같아요.

- `'press'` — 푸시버튼 누름 보고. 기본 설정이에요.
- `'release'` — 푸시버튼 뗌 보고.
- `'pulse'` — 외부 입력 포트의 전자 트리거 이벤트 보고.
- `'light'` — 빛 포트 포토다이오드가 빛 번쩍임을 받는 것 보고.
- `'tr'` — 스캐너 트리거 "TR" 수신 보고(DB-9 포트 7번 핀의 TTL 입력).
- `'all'` — 모든 이벤트 켜기.

`eventspec` 인자 없이 부르면 현재 켜져 있는 이벤트들의 이름을 돌려줘요. 반환값 `oldeventspec`의 정확한 형식은 원문이 따로 적지 않아 미확인으로 남겨요.
