# EyelinkDoDriftCorrection — 시행 전 드리프트 보정

- 원문: https://psychtoolbox.org/docs/EyelinkDoDriftCorrection
- 확인 날짜: 2026-12-25
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`success = EyelinkDoDriftCorrection(el [, x][, y][, draw][, allowsetup])`

시행 전에 드리프트 보정을 해요. ESC 키를 눌러 셋업으로 들어가면 반복하고, 셋업이 미리 그려 둔 그래픽을 지웠을 수도 있어요. 선택 인자 `x`·`y`·`draw`·`allowsetup`의 기본값과 반환값 `success`의 값 의미는 원문에 적혀 있지 않아 미확인이에요.

내부적으로 `Snd()`로 청각 피드백 음을 낼 수 있어요. 조건은 `el.targetbeep=1` 또는 `el.feedbackbeep=1`이고 `el.callback`이 기본 `PsychEyelinkDispatchCallback()`일 때예요. 같은 스크립트에서 `PsychPortAudio`를 쓰려면 `Snd` 도움말의 상호 운용 안내를 읽으라고 하고, SR-ResearchDemos 데모가 그보다 나은 방식을 보여 준다고 해요.

파일 위치는 `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkBasic/EyelinkDoDriftCorrection.m`예요.
