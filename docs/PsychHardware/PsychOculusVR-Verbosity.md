# PsychOculusVR('Verbosity') — 드라이버 메시지 상세 수준 조회·설정

- 원문: https://psychtoolbox.org/docs/PsychOculusVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`oldverbosity = PsychOculusVR('Verbosity' [, newverbosity]);`

드라이버 상태 메시지, 경고 메시지, 오류 메시지 등의 상세 수준을 조회하거나 설정해요. `newverbosity`는 선택 인자로 새 상세 수준이고, `oldverbosity`는 바꾸기 전 현재 설정된 상세 수준이에요.

유효한 설정은 다음과 같아요.

- 0 = 조용함
- 1 = 오류만
- 2 = 경고
- 3 = 정보
- 4 = 디버그
