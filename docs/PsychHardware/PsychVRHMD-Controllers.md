# PsychVRHMD('Controllers') — 연결된 컨트롤러 비트마스크 반환

- 원문: https://psychtoolbox.org/docs/PsychVRHMD
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`PsychVRHMD('Controllers', hmd);`

연결된 모든 컨트롤러의 비트마스크를 반환해요. 'GetInputState' 설명에 있는 OVR.ControllerType_XXX 플래그들의 조합일 수 있어요. HMD를 연 뒤 컨트롤러가 핫플러그로 연결되거나 분리되는 것은 감지하지 못해요. 즉 'Open' 시점에 탐지한 것만 반영해요.

[역주] 원문은 플래그 조합을 "bitand"라고 적었는데, 비트마스크 조합은 보통 논리합(OR)이므로 원문 표기 오류로 보여요. 실제 연산은 미확인이에요.
