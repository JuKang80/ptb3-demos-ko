# PsychRTBox('ButtonNames') — 버튼 이름 조회·지정

- 원문: https://psychtoolbox.org/docs/PsychRTBox (메인 페이지 하위 명령 설명)
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

`oldNames = PsychRTBox('ButtonNames' [, handle] [, newNames]);`

응답 박스 버튼 4개의 이름을 조회하거나 기본 이름 대신 다른 이름으로 바꿔요. 지정한 이름은 버튼 누름·뗌을 조회할 때 보고돼요.

기본값은 누름 이름이 '1', '2', '3', '4'인 셀 배열이고, 뗌은 이름 뒤에 'up'이 붙어 '1up', '2up', '3up', '4up'으로 보고돼요. 새 이름은 이름 문자열 4개짜리 셀 배열로 넘겨요. 예를 들어 `PsychRTBox('ButtonNames', [], {'7', 'whats', 'hick', 'screw'})`로 지정하면 누름 이름은 '7', 'whats', 'hick', 'screw'가 되고 뗌 이름은 '7up', 'whatsup', 'hickup', 'screwup'이 돼요.

버튼 이름 지정은 서로 달라야 해요. 같은 이름을 여러 버튼에 지정하는 건 허용되지 않아요.

[역주] 원문 예시의 `PychRTBox`는 PsychRTBox의 오타예요.
