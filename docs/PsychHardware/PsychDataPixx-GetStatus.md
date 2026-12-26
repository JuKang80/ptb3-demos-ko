# PsychDataPixx('GetStatus') — 드라이버 내부 상태 조회·대입

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`status = PsychDataPixx('GetStatus' [,newstatus]);`

드라이버 내부 상태 전체가 담긴 구조체 `status`를 가져와요. 선택적으로 새 상태 `newstatus`를 드라이버에 대입할 수 있어요. 정말로 뭘 하는지 잘 알 때만 새 상태를 대입하세요.
