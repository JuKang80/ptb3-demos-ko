# Datapixx('EnablePropixxSoftwareTestPatternLoad') — 비디오 입력을 DRAM에 직접 싣기 켜기

- 원문: https://psychtoolbox.org/docs/Datapixx-EnablePropixxSoftwareTestPatternLoad
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnablePropixxSoftwareTestPatternLoad');`

PROPixx가 현재 비디오 입력을 DRAM에 직접 실어, 나중에 GCD/Tscope 모드로 재생할 수 있게 켜는 명령이에요.

[역주] 원문은 GCD를 "CGD"로 적었고, "video input." 뒤에 마침표가 찍혀 문장이 끊겨 있어요.

예시는 `PROPixxGCDDemo.m`을 참고하라고 안내해요.

같이 보기: `DisablePropixxSoftwareTestPatternLoad`, `SetPropixxSoftwareTestPatternLoadPage`
