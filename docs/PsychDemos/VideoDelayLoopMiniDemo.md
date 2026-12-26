# VideoDelayLoopMiniDemo — 지연 시각 피드백 데모

- 원문: https://psychtoolbox.org/docs/VideoDelayLoopMiniDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

`VideoDelayLoopMiniDemo([delayframes = 0][, duration = 30][, roi][, firewireBasler = 0]);`

카메라와 디스플레이 조합을 통한 지연 시각 피드백을 위해 `PsychVideoDelayLoop()` 함수를 가장 단순하게 사용하는 방법을 보여 줘요.

`delayframes`는 요청한 지연을 캡처 프레임 단위로 나타내요. 0은 최소 지연, 즉 지연 0을 요청해 카메라와 디스플레이 조합의 최소값을 얻는 거예요. 데모는 보정에 약간의 시작 시간이 걸린 뒤 30초 동안 시각 피드백을 제공하고 끝나며, 다른 `duration`(초)을 지정할 수 있어요. `roi`의 의미는 원문에 설명이 없어 미확인이에요.

`firewireBasler`는 기본값이 0이에요. 1로 설정하면 Basler A602f IIDC-1394 호환 Firewire 카메라에 맞게 조정해요.

MacOS/X Intel MacBookPro와 내장 iSight 카메라에서 테스트했어요. 다만 이 루틴은 원래 GNU/Linux용으로 개발·테스트·최적화돼 다른 운영체제에서는 기능·유연성·성능이 제한돼요. Apple 내장 iSight 같은 USB 카메라의 고유 지연은 꽤 높아 낮은 지연 피드백에는 진지하게 쓸 수 없어요. 낮은 지연을 원하면 좋은 IIDC Firewire 카메라를 고르고, 정말 낮은 지연과 최적의 제어를 원하면 Linux를 쓰세요.

이 데모는 개념 증명일 뿐이에요. 주의해서 쓰세요.

파일 위치는 `Psychtoolbox/PsychDemos/VideoDelayLoopMiniDemo.m`이에요.

[역주] 원문의 "specifiy", "builtin", "Apples" 표기는 오타·표기로 보여요.
