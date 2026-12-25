# PsychOpenXR('Controllers') — 연결된 컨트롤러 비트마스크 조회

- 원문: https://psychtoolbox.org/docs/PsychOpenXR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`PsychOpenXR('Controllers', hmd);`

연결된 모든 컨트롤러의 비트마스크를 반환해요. `GetInputState`에 설명된 OVR.ControllerType_XXX 플래그들의 bitand일 수 있어요. 반환값 대입 형태는 원문 호출 구문에 적혀 있지 않아 미확인이에요.

[역주] 원문은 "Can be the bitand of"로 적혀 있어요. 비트 단위 OR로 합친 값이라는 뜻으로 보이지만, 원문 표기 그대로 옮겼어요.
