# PsychOculusVR1('FloatsProperty') — 부동소수점 배열 속성

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`oldValues = PsychOculusVR1('FloatsProperty', hmd, property [, newValues]);`

`hmd`에서 이름이 `property`인 부동소수점 배열 속성의 현재 값 `oldValues`를 가져오고, 선택적으로 새 값 `newValues`를 설정해요.

`property` 이름 문자열은 `OVR.KEY_XXX` 아래에 정의돼요. SDK 버전 1.11 기준으로 다음 부동소수점 속성이 있어요.

- `OVR.KEY_PLAYER_HEIGHT` = 피험자의 키(미터)인 `[Height]`
- `OVR.KEY_EYE_HEIGHT` = 지면 위 피험자 눈의 높이(미터)인 `[Height]`
- `OVR.KEY_NECK_TO_EYE_DISTANCE` = 목에서 눈까지의 거리 `[horizontal, vertical]`(미터)
- `OVR.KEY_EYE_TO_NOSE_DISTANCE` = 눈에서 코까지의 거리 `[horizontal, vertical]`(미터)
