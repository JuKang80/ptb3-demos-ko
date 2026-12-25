# EyelinkUpdateDefaults — 바뀐 기본값 구조체를 콜백에 전달

- 원문: https://psychtoolbox.org/docs/EyelinkUpdateDefaults
- 확인 날짜: 2026-12-25
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`EyelinkUpdateDefaults(el)`

캘리브레이션 기본값 구조체에 생긴 변경을 콜백 함수에 전달해요. `EyelinkInitDefaults`가 돌려준 구조체를 고쳤으면 그 뒤에 호출해요. 예를 들어 `el = EyelinkInitDefaults(window);` 뒤에 `el.backgroundColour = BlackIndex(window);`처럼 배경색을 바꾸고 `EyelinkUpdateDefaults(el);`을 불러요.

원문에는 작성·수정 이력으로 2011-01-27 NJ 작성, 2012-12-19 IA의 하드코딩된 콜백 수정이 적혀 있어요. 파일 위치는 `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkBasic/EyelinkUpdateDefaults.m`예요.

[역주] 호출 구문이 원문에 `USAGE = EyelinkUpdateDefaults(el)`로 적혀 있어요. 반환값을 받는 형태인지는 본문에 설명이 없어 미확인이에요.
