# PsychOculusVR1('StringProperty') — 문자열 속성

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`oldString = PsychOculusVR1('StringProperty', hmd, property [, defaultString][, newString]);`

`hmd`에서 이름이 `property`인 문자열 속성의 현재 문자열 `oldString`을 가져오고, 선택적으로 새 문자열 `newString`을 설정해요. 속성이 아직 없거나 문자열 값이 할당되지 않았으면 선택적으로 `defaultString`을 반환해요.

`property` 이름 문자열은 `OVR.KEY_XXX` 아래에 정의돼요. SDK 버전 1.11 기준으로 다음 문자열 속성이 있어요.

- `OVR.KEY_USER` = 사용자 이름
- `OVR.KEY_NAME` = 이름
- `OVR.KEY_GENDER` = 성별 `'Male'`, `'Female'`, `'Unknown'` 중 하나
- `OVR.KEY_DEFAULT_GENDER` = `'Unknown'`
