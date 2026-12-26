# Gamepad('Unplug') — USB 구성 변경 뒤 재인식 준비

- 원문: https://psychtoolbox.org/docs/Gamepad
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌 (Gamepad 메인 페이지 성능 팁 기준, 한국어 설명·요약 재구성. 단독 페이지 미확인)

`Gamepad('Unplug')`

USB 장치를 꽂거나 빼거나 다시 꽂은 뒤에는 이 명령이나 `clear all`을 반드시 호출해야, 다음 Gamepad 호출에서 바뀐 하드웨어 구성을 인식해요.

다만 원문은 실제로는 `clear all`을 권해요. `Gamepad('Unplug')`가 macOS가 아닌 시스템에서 안정적으로 동작하지 않기 때문이에요. 반환값과 추가 인자는 메인 페이지에 없어 미확인이에요.
