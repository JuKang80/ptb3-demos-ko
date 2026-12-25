# PsychOculusVR1('Controllers') — 연결된 컨트롤러 조회

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`PsychOculusVR1('Controllers', hmd);`

연결된 모든 컨트롤러의 비트마스크를 반환해요. 'GetInputState'에 설명된 OVR.ControllerType_XXX 플래그들의 비트 AND(bitand) 조합일 수 있어요. HMD를 연 뒤 컨트롤러를 핫플러그로 꽂거나 빼는 것은 감지하지 못해요. 즉, 'Open' 시점에만 확인해요.

[역주] 원문 호출 구문에는 반환값 대입 형태가 적혀 있지 않아 실제 반환 변수 형태는 미확인이에요. 또 "bitand"와 "Iow." 표기가 원문에 있어요.
