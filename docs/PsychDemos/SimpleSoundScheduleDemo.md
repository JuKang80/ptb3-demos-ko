# SimpleSoundScheduleDemo — 소리 스케줄 간단 데모

- 원문: https://psychtoolbox.org/docs/SimpleSoundScheduleDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`SimpleSoundScheduleDemo`

PsychPortAudio 소리 스케줄 함수의 아주 기본적인 적용을 보여 주는 PsychDemos 데모예요. 어떤 트리거 이벤트를 기준으로 특정 시각, 예를 들어 트리거 뒤 5초, 10초, 15초에 내보낼 1초짜리 삐 소리 시퀀스를 정의해요. 여기서 트리거 이벤트는 키 입력이지만, 시각 자극 시작 시점이나 다른 외부 트리거 신호 수신 같은 다른 것이어도 돼요.

데모는 3시행을 수행하는데, 각 시행마다 키 입력을 기다린 뒤 삐 소리 3개 스케줄을 실행해요. 3시행이 끝나면 종료해요. 더 복잡한 적용과 소리 스케줄 사용법은 BasicSoundScheduleDemo를, 오디오 믹싱이 있는 복잡한 혼합은 BasicAMAndMixScheduleDemo를 보라고 안내해요. 호출 구문의 인자는 원문에 없어 미확인이에요.

파일 위치는 `Psychtoolbox/PsychDemos/SimpleSoundScheduleDemo.m`이에요.
