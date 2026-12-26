# EyelinkLegacyDoTrackerSetup — 구형 트래커 설정 (deprecated)

- 원문: https://psychtoolbox.org/docs/EyelinkLegacyDoTrackerSetup
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

`result = EyelinkLegacyDoTrackerSetup(el [, sendkey])`예요. 원문은 이 함수가 deprecated(사용 중단 권고)이고 유지보수되지 않으며 더 이상 권장되지 않는다고 밝히고, 현대적인 대안으로 `EyelinkDoTrackerSetup()`를 쓰라고 해요.

- `el` — Eyelink 기본값이에요.
- `sendkey` — 특정 모드로 바로 들어가게 정하는 선택 인자예요. 콜백 기반 트래커 설정용으로 `el.callback`이 정의돼 있으면 무시돼요.
  - `'v'` 검증 시작, `'c'` 캘리브레이션 시작, `'d'` 드리프트 보정 시작, `13` 또는 `el.ENTER_KEY`는 'eye' 설정 이미지 표시예요.

`el.targetbeep=1` 또는 `el.feedbackbeep=1`이고 `el.callback`이 기본 `PsychEyelinkDispatchCallback()`로 설정돼 있으면, 내부에서 Beeper()와 Snd()로 청각 피드백 톤을 재생해요. PsychPortAudio를 함께 쓰는 스크립트에서는 Snd 도움말을 읽어 PsychPortAudio와 Eyelink 피드백 소리가 제대로 함께 동작하게 하라고 안내해요.

`result`의 의미는 원문에 없어 미확인이에요. 경로: `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkBasic/EyelinkBasicLegacy/EyelinkLegacyDoTrackerSetup.m`
