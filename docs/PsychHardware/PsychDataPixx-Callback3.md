# PsychDataPixx(3) — DataPixx 온스크린 창 종료 콜백

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`PsychDataPixx(3);`

내부 콜백으로, DataPixx 온스크린 창을 닫을 때 호출돼요. 장치에 항등 CLUT(identity clut)를 복원하고 기본 비디오 모드와 설정을 되돌리며, 장치 연결을 닫고 데이터 구조를 정리하는 등 종료 시 필요한 작업을 수행해요.
