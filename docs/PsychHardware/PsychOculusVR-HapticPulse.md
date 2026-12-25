# PsychOculusVR('HapticPulse') — 햅틱 펄스 (가짜)

- 원문: https://psychtoolbox.org/docs/PsychOculusVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`pulseEndTime = PsychOculusVR('HapticPulse', hmd, controllerType [, duration=2.5][, freq=1.0][, amplitude=1.0]);`

햅틱 피드백 펄스를 흉내 내요. 클래식 Oculus 드라이버는 햅틱 피드백을 지원하지 않아 실제로는 아무것도 하지 않고, 그럴듯하지만 일관된 `pulseEndTime`만 반환해요. 기본값은 `duration=2.5`, `freq=1.0`, `amplitude=1.0`이에요. 각 인자의 단위와 의미는 원문에 없어 미확인이에요.

[역주] 원문에 "but return a made up"처럼 동사 형태가 어긋난 표기가 있어요.
