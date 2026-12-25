# Eyelink('SendKeyButton') — 키·버튼 상태 변화를 트래커에 보내기

- 원문: https://psychtoolbox.org/docs/Eyelink-SendKeyButton
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[result =] Eyelink('SendKeyButton', code, mods, state)
```

키·버튼 상태 변화를 트래커에 보내요. `code`는 `KB_BUTTON`, `mods`는 버튼 번호이며, `state`는 `KB_PRESS`, `KB_RELEASE`, `KB_REPEAT` 중 하나예요. 반환값은 `OK_RESULT` 또는 `LINK_TERMINATED_RESULT`예요.

[역주] 원문은 "sends key/button state chane to tracker"라고 적어 change의 철자가 틀렸어요. 상수들의 숫자값은 원문에 없어 미확인으로 남겨요.
