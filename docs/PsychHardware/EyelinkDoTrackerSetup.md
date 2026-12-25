# EyelinkDoTrackerSetup — 트래커 설정

- 원문: https://psychtoolbox.org/docs/EyelinkDoTrackerSetup
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

`result = EyelinkDoTrackerSetup(el [, sendkey])`예요.

- `el` — Eyelink 기본값이에요.
- `sendkey` — 특정 모드로 바로 들어가게 정하는 선택 인자예요. 콜백 기반 트래커 설정용으로 `el.callback`이 정의돼 있으면 무시돼요.
  - `'v'` 검증 시작, `'c'` 캘리브레이션 시작, `'d'` 드리프트 보정 시작, `13` 또는 `el.ENTER_KEY`는 'eye' 설정 이미지 표시예요.

`el.targetbeep=1` 또는 `el.feedbackbeep=1`이고 `el.callback`이 기본 `PsychEyelinkDispatchCallback()`로 설정돼 있으면, 내부에서 Snd()로 청각 피드백 톤을 재생할 수 있어요. PsychPortAudio를 함께 쓰는 스크립트에서는 Snd 도움말을 읽어 두 소리가 제대로 함께 동작하게 하라고 안내하고, SR-ResearchDemos 데모들이 Snd 도움말보다 더 나은 접근법을 보여 준다고 해요.

[역주] 원문의 `SR-ResearchDemos` 링크 표기는 `SR-`와 `ResearchDemos`로 나뉘어 보여요.

`result`의 의미는 원문에 없어 미확인이에요. 경로: `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkBasic/EyelinkDoTrackerSetup.m`
