# ProceduralColorGratingDemo — 절차적 셰이더로 색 격자 자극 만들기

- 원문: https://psychtoolbox.org/docs/ProceduralColorGratingDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

ProceduralColorGratingDemo는 절차적 색 격자를 쓰는 방법을 보여 주는 색 격자 절차적 셰이더 자극 데모예요. 소속 폴더는 PsychDemos예요. 색 격자는 색 소스가 하나가 아니라 둘이에요. 반대색(opponent) 채널을 이해하는 데 유용한 자극 부류예요. 표준 PTB 격자 셰이더로는 이 부류의 격자를 만들 수 없어요. 절차적 셰이더는 사인파나 구형파 격자를 만들 수 있고, 방사형 조리개를 설정할 수 있어요.

> [역주] 원문은 opponent를 opponenet로 적었어요.

사용법은 원문에 `ProceduralColorGratingDemo()`로 적혀 있어요. 선택 입력으로는 `color1`(격자의 첫 번째 색, 기본값 빨강 [1 0 0 1]), `color2`(격자의 두 번째 색, 기본값 초록 [0 1 0 1]), `baseColor`(대비에 따라 color1과 color2가 섞이는 기준 색으로, 보통 PTB의 배경색으로 설정하며 이 데모의 기본값은 배경색 [0.5 0.5 0.5 1])가 안내돼요. 다만 호출 구문에 이 인자들을 어떤 순서로 넣는지는 원문에 적혀 있지 않아 미확인이에요.

이력은 01/03/2020 초기 버전(Ian Andolina)이에요. 날짜 표기가 월/일/연도인지 일/월/연도인지는 원문만으로 미확인이에요.

파일 위치는 `Psychtoolbox/PsychDemos/ProceduralColorGratingDemo.m`이에요.
