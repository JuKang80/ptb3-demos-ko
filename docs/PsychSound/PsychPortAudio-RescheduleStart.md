# PsychPortAudio('RescheduleStart') — 예약된 시작 시각 바꾸기

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-RescheduleStart
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
startTime = PsychPortAudio('RescheduleStart', pahandle, when [, waitForStart=0] [, repetitions] [, stopTime]);
```

이미 시작한 PortAudio 오디오 장치의 요청 시작 시각 `when`을 바꿔요. `Start` 하위 함수로 장치를 시작했지만, `Start`에 준 `when` 시각이 아직 한참 미래라 장치가 실제로 재생을 시작하지 않은 상태에서는, 이 함수로 시작을 다른 `when` 시각으로 다시 예약할 수 있어요. 0을 주면 즉시 시작해요.

`pahandle`은 시작할 장치의 핸들이에요. 장치를 시작한다는 것은 출력 장치는 재생을, 캡처 장치는 녹음을, 전이중 장치는 둘 다 시작한다는 뜻이에요.

- `waitForStart`를 1로 두면 장치가 실제로 시작할 때까지 기다려요. 기본값은 즉시 계속 진행하는 것, 즉 장치 시작만 예약하는 거예요.
- `when`은 장치가 시작해야 하는 요청 시각이에요. 기본값은 0, 즉 즉시 시작이에요. 0이 아닌 시스템 시간을 주면 PTB가 요청 시각에 장치를 시작하려고 최선을 다하지만, 시작 정확도는 운영체제, 오디오 하드웨어, 시스템 부하에 달려 있어요.
- `waitForStart`가 0이 아닌 값이면, 즉 PTB가 소리 시작을 기다려야 하면, 선택 반환값 `startTime`에 첫 오디오 샘플이 스피커에 닿은 시각의 추정치, 즉 실제 시작 시각이 담겨요.
- `when` 값은 항상 재생을 가리켜 재생 시작 시각을 정해요. 전이중 모드에서 캡처 시작 시각은 재생 시작 시각과 관련되지만 같지는 않아요. 순수 캡처 모드(재생 없음)에서는 `when`이 무시되고 캡처는 항상 즉시 시작해요. 여러 타임스탬프의 의미는 `GetStatus` 하위 함수 도움말을 보세요.
- `repetitions` 파라미터를 주면 재생 반복 횟수를 바꿔요. 생략하면 `PsychPortAudio('Start')` 함수의 `repetitions` 값을 써요. 의미는 `Start` 함수 설명을 보세요.
- `stopTime`은 `Start` 함수의 `stopTime` 파라미터를 덮어쓰는 선택값이에요. 설명은 그쪽을 보세요.

## 같이 보기
Open
