# PsychOpenXR('Verbosity') — 드라이버 메시지 상세도 조회·설정

- 원문: https://psychtoolbox.org/docs/PsychOpenXR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`oldverbosity = PsychOpenXR('Verbosity' [, newverbosity]);`

드라이버 상태·경고·오류 메시지의 상세도를 조회·설정해요. `newverbosity`는 선택적인 새 상세도이고, `oldverbosity`는 바꾸기 전 현재 상세도예요. 유효한 값은 0=조용함, 1=오류만, 2=경고, 3=정보, 4=디버그예요.
