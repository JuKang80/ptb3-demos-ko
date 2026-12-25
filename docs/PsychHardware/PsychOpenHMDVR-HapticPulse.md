# PsychOpenHMDVR('HapticPulse') — 햅틱 피드백 펄스

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`pulseEndTime = PsychOpenHMDVR('HapticPulse', hmd, controllerType [, duration=2.5][, freq=1.0][, amplitude=1.0]);`

지정한 `hmd`에 연결된 지정 `controllerType` 컨트롤러에 햅틱 피드백 펄스, 즉 컨트롤러 진동을 일으켜요. `duration`은 펄스 지속 시간(초)이고 기본으로는 최대 2.5초까지 실행돼요. `freq`는 0.0~1.0 범위의 정규화된 주파수예요. 0을 주면 진행 중인 펄스를 꺼요. `amplitude`는 0.0~1.0 범위로 정규화된 진동 진폭이에요.

[역주] 원문에서 `pulse.` 뒤에 공백 없이 `'amplitude'`가 이어져요. `pulseEndTime`의 의미는 원문에 설명이 없어 미확인이에요.
