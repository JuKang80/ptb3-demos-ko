# BasicAMAndMixScheduleDemo — 소리 스케줄·볼륨·AM·믹싱 기본 데모

- 원문: https://psychtoolbox.org/docs/BasicAMAndMixScheduleDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`BasicAMAndMixScheduleDemo([device])`

PsychDemos 소속 데모로, 소리 스케줄과 볼륨 조절, 진폭 변조(AM), 여러 보이스의 오디오 믹싱 기본 사용법을 보여 줘요. `device`는 선택 인자로, 세부 의미는 원문에 없어 미확인이에요.

마스터-슬레이브 오디오 장치를 써서 여러 보이스를 재생하고 여러 소리를 섞는 법, 슬레이브별 볼륨과 마스터 볼륨을 직접 조절하는 법을 보여 줘요. 슬레이브 장치마다 AM 진폭 변조를 적용하고, 장치들과 AM 변조를 동기화하는 법도 다뤄요. 소리 스케줄로 소리 사이 타이밍을 정확히 맞춘 반복 소리 시퀀스를 만드는 법도 보여 줘요.

더 고급 스케줄 사용법은 `BasicSoundScheduleDemo`, 믹싱·변조기 등 더 고급 내용은 `BasicMultiTrackAudioRecorderDemo`를 보라고 안내해요. 파일 위치는 `Psychtoolbox/PsychDemos/BasicAMAndMixScheduleDemo.m`이에요.
