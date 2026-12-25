# PsychOculusVR('Controllers') — 연결된 컨트롤러 비트마스크

- 원문: https://psychtoolbox.org/docs/PsychOculusVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`PsychOculusVR('Controllers', hmd);`

연결된 컨트롤러 전체의 비트마스크를 반환해요. 값은 `GetInputState`에 설명된 `OVR.ControllerType_XXX` 플래그들의 비트 AND 조합이 될 수 있어요. HMD를 연 뒤 컨트롤러가 핫플러그로 연결되거나 빠지는지는 감지하지 못하고, `Open` 시점에 조회한 결과만 반영해요. 클래식 Oculus 드라이버는 전용 컨트롤러를 지원하지 않아 항상 0을 반환해요.

[역주] 원문에 "bitand"와 "Iow." 표기가 있어요. 또 호출 구문에 반환값 대입이 없어 반환값을 받는 형태는 미확인이에요.
