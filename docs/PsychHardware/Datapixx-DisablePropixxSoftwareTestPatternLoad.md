# Datapixx('DisablePropixxSoftwareTestPatternLoad') — 비디오 입력을 DRAM에 직접 싣기 끄기

- 원문: https://psychtoolbox.org/docs/Datapixx-DisablePropixxSoftwareTestPatternLoad
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('DisablePropixxSoftwareTestPatternLoad');`

원문 설명은 PROPixx가 현재 비디오 입력을 DRAM에 직접 실어, 나중에 GCD/Tscope 모드로 재생할 수 있게 된다고 적혀 있어요.

[역주] 명령 이름은 Disable인데 설명은 Enable 페이지와 똑같아 복사 오류로 보여요. 끈 뒤 동작은 미확인이라 원문 그대로 옮겨요. GCD를 "CGD"로 적은 것과 "video input." 뒤 마침표도 Enable 페이지와 같아요. 같이 보기에도 Enable이 아니라 자기 자신인 `DisablePropixxSoftwareTestPatternLoad`가 들어 있어요.

예시는 `PROPixxGCDDemo.m`을 참고하라고 안내해요.

같이 보기: `DisablePropixxSoftwareTestPatternLoad`, `SetPropixxSoftwareTestPatternLoadPage`
