# SimpleVoiceTriggerDemo — 음성 트리거 데모

- 원문: https://psychtoolbox.org/docs/SimpleVoiceTriggerDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`SimpleVoiceTriggerDemo([triggerlevel=0.1][, device])`

PsychPortAudio로 "음성 트리거"를 구현하는 아주 기본적인 사용법을 보여 주는 PsychDemos 데모예요. 실제로는 "음성 반응시간"만 수집하고 반응 자체는 저장하지 않아요. 반응 자체의 소리 벡터를 가져와 저장하는 법은 BasicSoundInputDemo를 보라고 안내해요.

어느 경우든 외부 측정 장비로 사운드 하드웨어의 타이밍이 올바른지 반드시 검증해야 하며, 예를 들어 PsychPortAudioTimingTest 스크립트나 대략적인 테스트인 AudioFeedbackLatencyTest와 함께 쓸 수 있어요. 시스템 소프트웨어·하드웨어·Psychtoolbox 설치에 큰 변경이 있은 뒤 한 번만 하면 되지만, 이런 검증을 피할 합리적인 방법은 없다고 원문은 말해요.

두 가지 방법이 시연되며, 자세한 내용은 이 파일의 소스 코드를 읽으라고 해요. 방법 I에서는 "반응 창"이 5초로 고정돼, 일찍 반응하든 늦게 반응하든 전혀 반응하지 않든 시행이 항상 5초 동안 지속돼요. 방법 II에서는 기본 녹음 장치에서 소리를 캡처하며 진폭이 `triggerlevel`을 넘을 때까지 기다려요. triggerlevel을 넘으면 소리 캡처가 멈추고, 추정된 "음성 시작 시점"을 시스템 시간으로 반환해요.

파일 위치는 `Psychtoolbox/PsychDemos/SimpleVoiceTriggerDemo.m`이에요.

[역주] 원문의 "systems software"는 system's software의 표기로 보여요.
