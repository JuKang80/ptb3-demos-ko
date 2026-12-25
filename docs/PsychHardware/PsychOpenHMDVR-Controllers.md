# PsychOpenHMDVR('Controllers') — 연결된 컨트롤러 비트마스크

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`PsychOpenHMDVR('Controllers', hmd);`

연결된 컨트롤러 전체의 비트마스크를 반환해요. 'GetInputState'에 설명된 OVR.ControllerType_XXX 플래그들의 비트 AND(bitand)로 표현될 수 있어요. HMD를 연 뒤 컨트롤러를 핫플러그하거나 뽑은 경우는 감지하지 못해요. 즉 'Open' 시점에만 확인해요.

[역주] 원문은 "bitand"와 "Iow."(즉, in other words의 줄임) 표기를 쓰고, 반환값 대입 형태는 원문에 없어 미확인이에요.
