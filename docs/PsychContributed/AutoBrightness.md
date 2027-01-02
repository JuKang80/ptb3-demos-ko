# AutoBrightness — Mac 자동 밝기 조절 켜고 끄기 (구식)

> 📘 원문 번역본: [AutoBrightness — 원문 충실 번역](../../docs-full-ko/PsychContributed/AutoBrightness.md)

- 원문: https://psychtoolbox.org/docs/AutoBrightness
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

호출 구문은 `[oldSetting, status] = AutoBrightness([screenNumber=0][, newSetting])`예요.

구식(OBSOLETE)이라 대신 MacDisplaySettings를 쓰라고 적혀 있어요. 더 빠르고 안정적이에요. 옛 프로그램을 지원하려고 이 함수는 MacDisplaySettings를 단순히 호출하도록 다시 작성됐어요. 다만 AutoBrightness 호출을 아래 설명을 본보기로 삼아 직접 MacDisplaySettings 호출로 바꾸는 편이 좋고, AutoBrightness가 필요하면 MacDisplaySettings의 다른 제어도 필요할 가능성이 크다고 해요.

Mac OS X 시스템 환경설정 디스플레이 패널의 자동 밝기 조절 체크박스를 읽고 설정해요. `newSetting`(정수 0 또는 1)은 자동 밝기를 켤지(1) 끌지(0)를 나타내요. 인자 없이 호출하거나 0·1이 아닌 값을 주면 아무것도 바뀌지 않아요. 현재 상태는 반환값 `oldSetting`(0 또는 1)에 항상 보고돼요. 선택 반환값 `status`는 AppleScript가 실패하지 않는 한 항상 0이에요.

이력으로는 Denis Pelli가 5월 21일에 작성했고, Mario Kleiner가 6월 1일에 화면 지정 코드를 시험 없이 추가했으며, 2015년 6월 11일에 반환값을 문자열에서 double로 바꿨고, 2020년 5월 6일에 MacDisplaySettings 호출로 교체했어요.

[역주] 이력의 첫 두 날짜는 연도가 원문에 없어 미확인이에요. applescript와 Mac OS X 표기도 원문 그대로예요.

파일 위치는 `Psychtoolbox/PsychContributed/AutoBrightness/AutoBrightness.m`예요.
