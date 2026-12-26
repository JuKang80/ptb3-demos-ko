# BasicSoundChannelHoppingDemo — 다채널 사운드카드 채널 순회 데모

- 원문: https://psychtoolbox.org/docs/BasicSoundChannelHoppingDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`BasicSoundChannelHoppingDemo([nrChannels][, device])`

PsychDemos 소속 데모로, 다채널 사운드카드를 출력용으로 열고 오디오 슬레이브 장치를 써서 각 오디오 출력 채널에 모노 비프음을 차례로 내보내요. 모든 스피커·출력 채널을 훑듯 지나가는 방식이에요. 키를 누르고 있으면 종료해요.

- `nrChannels`: 순회할 채널 수예요. `device`를 생략하면 출력 채널이 `nrChannels`개인 첫 적합 오디오 장치를 열려고 시도해요.
- `device`: 고를 소리 장치 인덱스예요. 생략하면 `nrChannels`에 맞춰 장치를 고르고, 둘 다 생략하면 첫 오디오 장치를 골라요.

파일 위치는 `Psychtoolbox/PsychDemos/BasicSoundChannelHoppingDemo.m`이에요.
