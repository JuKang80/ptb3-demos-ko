# BasicSoundPhaseShiftDemo — 위상 이동 사인파 실시간 재생 데모

- 원문: https://psychtoolbox.org/docs/BasicSoundPhaseShiftDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌·설명 재구성 (외부 링크 두 개는 주소만 적음)

`BasicSoundPhaseShiftDemo([showit=1][, targetChannel=1])`

PsychDemos 소속 데모로, 위상을 동적으로 조절할 수 있는 위상 이동 사인파를, 위상을 바꿀 때 들리는 인공음 없이 재생하는 법을 보여 줘요. `PsychPortAudio`의 실시간 믹싱과 삼각함수 계산을 써서, 상대 진폭이 다른 코사인파와 사인파 쌍의 가중합으로 원하는 위상의 코사인파를 실시간 합성해요.

사인파는 한 소리 채널에, 같은 주파수에 90도 위상 이동한 코사인파는 다른 채널에 넣어요. 두 채널을 `PsychPortAudio`가 실시간으로 섞는데 채널별 상대 볼륨(진폭이자 믹스 가중치)을 조절할 수 있고, 이 2채널 가중 믹스 결과가 실제 사운드카드의 2번 오디오 출력 채널로 나가 같은 주파수의 위상 이동 코사인파가 돼요. 상대 볼륨을 바꾸면 불연속이나 인공음 없이 출력파의 위상이 실시간으로 바뀌어요. 적절한 상대 볼륨은 원하는 위상 이동에서 계산해 내부 하위 함수 `updatePhase()`에서 설정해요.

`targetChannel == 1`이면 기준 사인파를 사운드카드 1번 오디오 채널로도 내보내, 스피커·변환기 두 개 중 하나는 위상 이동 사인파를, 다른 하나는 그 기준을 출력하게 할 수 있어요. 테스트용으로 `targetChannel == 2`로 두면 기준 사인파와 위상 이동 코사인파를 모두 출력 스피커 채널 2로 섞어 보강·상쇄 간섭을 흉내 낼 수 있어요. `showit == 1`이면 두 사운드카드 채널로 보내는 오디오 신호를 캡처해 Psychtoolbox 온스크린 창에 시각화해요. 실제 청각 실험에서는 `targetChannel == 1`로 두고 외부 마이크와 오실로스코프 등으로 실제 오디오 출력을 독립적으로 확인하라고 원문은 권해요.

사용 사례로 PsychPortAudio 위상 변경 관련 포럼 글(https://psychtoolbox.discourse.group/t/can-i-change-the-phase-of-a-sine-wave-with-psychportaudio/4086)과 공기 전도·골전도 소리의 상쇄 연구(https://www.researchgate.net/publication/6535047_Simultaneous_cancellation_of_air_and_bone_conduction_tones_at_two_frequencies_Extension_of_the_famous_experiment_by_von_Bekesy)를 링크해요. AM 진폭 변조를 거는 법은 `BasicAMAndMixScheduleDemo`를 보라고 안내하며, 이 데모는 유료 지원 요청으로 후원받아 만들었다고 밝혀요.

조작법은 ESCAPE 키로 종료하고, 좌우 커서 키로 위상을 대화식으로 이동해요.

- `showit`: 1이면 출력 신호를 시각화해요. 채널 1은 빨강, 채널 2는 초록이에요. 기본값은 표시하는 1이에요.
- `targetChannel`: 고정 위상 기준 신호를 어느 채널로 내보낼지 정해요. 1은 채널 1(기본값)이고, 2는 위상 이동 신호와 같은 채널 2로 내보내 간섭을 보여 줘요. 위상 이동 신호는 항상 채널 2로 가요.

파일 위치는 `Psychtoolbox/PsychDemos/BasicSoundPhaseShiftDemo.m`이에요.

[역주] 원문의 "relative to th other speaker"에서 th는 the의 오타로 보여요. "capture the audio signal send to both soundcard channel"도 동사·수 표기가 어긋나 있고, oscillograph는 보통 oscilloscope라고 쓰는 장비를 가리키는 것으로 보여요.
