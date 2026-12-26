# PsychPortAudio('Stop') — 오디오 장치 멈추기

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-Stop
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[startTime endPositionSecs xruns estStopTime] = PsychPortAudio('Stop', pahandle [, waitForEndOfPlayback=0] [, blockUntilStopped=1] [, repetitions] [, stopTime]);
```

PortAudio 오디오 장치를 멈춰요. `pahandle`은 멈출 장치의 핸들이에요.

- `waitForEndOfPlayback=1`: 오디오 스트림 재생이 스스로 끝날 때까지 기다려요. 재생 길이가 정해진 경우에만 의미가 있어요. 무한 반복이면 영원히 안 끝나므로 무시되고, 이 호출이나 'Start'에서 `stopTime`을 정하지 않았을 때도 무시돼요. 순수 녹음 세션에서도 무시돼요.
- `waitForEndOfPlayback=0`(기본값): 소리가 다 재생되길 기다리지 않고 멈춤을 요청해요. 하드웨어에 마무리를 부탁하는 정중한 요청이라, 호출 뒤에도 몇 밀리초간 소리가 이어질 수 있어요.
- `waitForEndOfPlayback=2`: 가청 아티팩트가 생기더라도 하드웨어가 허용하는 한 가장 빨리 재생·캡처를 중단해요. 보통 멈춤보다 빠를 수도, 아닐 수도 있어 하드웨어에 달렸어요. 최악의 경우 하드웨어 내부 버퍼에 남은 소리를 다 재생하므로, 멈춤 지연이 시작 지연과 같아져요. 원문 예시로 2세대 Intel MacBook Pro는 최적 조건(buffersize=64, frequency=96000, OS/X 10.4.10, 다른 사운드 앱 없음)에서 멈춤 지연이 대략 5~6밀리초였어요.
- `waitForEndOfPlayback=3`: 지금 멈추려 하지 않아요. 반복 횟수나 `stopTime`에 도달해 재생이 스스로 멈추길 기다리거나, 기다림 없이 `repetitions`·`stopTime` 설정만 바꿀 때 써요.
- `blockUntilStopped`: 기본값 1이면 소리 처리가 실제로 멈출 때까지 기다리고, 0이면 멈춤을 예약만 하고 최소 지연으로 반환해요. `waitForEndOfPlayback=1`이면 이 값은 의미가 없고 항상 멈춤 완료까지 막혀요.
- `stopTime`·`repetitions`: 재생이 스스로 멈출 시스템 시각이나 반복 횟수를 새로 정해, 'Start'·'RescheduleStart' 때의 설정을 덮어써요.

## 반환값
- `startTime`: 멈춘 스트림이 실제로 재생·녹음을 시작한 시점의 추정값이에요. 대기 모드 시작 명령이 돌려주는 타임스탬프와 같아요.
- `endPositionSecs`: 최종 재생·녹음 위치(초)예요.
- `xruns`: 버퍼 오버런·언더런 횟수예요. 글리치가 없으면 0이어야 하지만, 검출 알고리즘이 일부 글리치를 놓칠 수 있어 0이라고 글리치가 없었다는 보장은 아니에요.
- `estStopTime`: 재생이 멈췄을 것으로 추정되는 시각이에요.
- `blockUntilStopped`를 0으로 두면 반환값은 정의되지 않아요.

[역주] 원문에 "would be the the same"처럼 the가 중복된 오타가 있어요. 의미는 그대로 읽어 번역했어요.
