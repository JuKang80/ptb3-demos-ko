# PsychRTBox('TTLResting') — DB-25 TTL 극성 조회·설정

- 원문: https://psychtoolbox.org/docs/PsychRTBox (메인 페이지 하위 명령 설명)
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

`[oldValue] = RTBox('TTLResting' [, handle][, newLevel]);`

[역주] 원문은 이 명령만 PsychRTBox가 아닌 RTBox로 적었어요. 대체 드라이버 이름과 겹치는 표기라 어느 쪽이 맞는지는 미확인으로 남겨요.

DB-25 1~8번 핀의 TTL 극성을 조회하거나 설정해요. 기본값은 0으로, TTL 휴지 상태가 낮음(low)이에요. `newLevel`을 0이 아닌 값으로 설정하면 휴지 TTL이 높은 수준(high)이 돼요. 핀마다 다른 극성이 필요하면 개발자에게 알려 달라고 원문에 적혀 있어요. 이 함수는 펌웨어 버전 3.1 이후에서만 지원해요.

버전 5.0 이후에는 `newLevel`에 두 번째 값이 있어 17~24번 핀의 극성을 정해요.
