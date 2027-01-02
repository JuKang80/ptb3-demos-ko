# PsychPortAudio('RescheduleStart') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-RescheduleStart
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('RescheduleStart') — 예약된 시작 시각 바꾸기](../../docs/PsychSound/PsychPortAudio-RescheduleStart.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
startTime = PsychPortAudio('RescheduleStart', pahandle, when [, waitForStart=0] [, repetitions] [, stopTime]);
```

이미 시작 명령을 내린 PortAudio 오디오 장치의 요청 시작 시각 `'when'`을 수정합니다.

`'Start'` 하위 함수를 통해 오디오 장치를 시작했으나(`'Start'` 메서드에 전달한 `'when'` 시각이 아직 한참 미래여서) 장치가 실제로 재생을 시작하기 *전에* 이 함수를 사용하면 즉시 시작을 뜻하는 `0`을 포함해 다른 `'when'` 시각으로 시작을 재예약할 수 있습니다.

- `'pahandle'`: 시작할 장치의 핸들입니다. 장치를 시작한다는 것은 출력 장치에서는 재생을 시작하고, 캡처 장치에서는 녹음을 시작하며, 전이중(full duplex) 장치에서는 둘 다 수행함을 의미합니다.
- `'waitForStart'`: `1`로 설정하면 장치가 실제로 시작될 때까지 대기합니다. 기본값은 즉시 진행하는 것, 즉 장치의 시작을 예약만 하는 것입니다.
- `'when'`: 장치가 시작되어야 할 요청 시각입니다. 기본값은 `0`(즉시 시작)입니다. `0`이 아닌 시스템 시각으로 설정하면 PTB가 요청한 시각에 장치를 시작하기 위해 최선을 다하지만, 시작 정확도는 운영체제, 오디오 하드웨어 및 시스템 부하에 따라 달라집니다. `'waitForStart'`가 `0`이 아닌 값으로 설정된 경우(즉, PTB가 사운드 시작까지 대기하도록 한 경우), 선택적 반환 인자 `'startTime'`에는 첫 번째 오디오 샘플이 스피커에 도달한 시점(실제 시작 시각)의 추정치가 담깁니다.

`'when'` 값은 항상 재생을 가리키므로 재생의 시작 시각을 정의한다는 점에 유의하십시오. 전이중(duplex) 모드에서 캡처의 시작 시각은 재생의 시작 시각과 관련이 있지만 동일하지는 않습니다. 순수 캡처 모드(재생 없음)에서는 `'when'`이 무시되며 캡처는 항상 즉시 시작됩니다. 다양한 타임스탬프의 의미에 대한 자세한 내용은 하위 함수 `'GetStatus'`의 도움말을 참고하십시오.

- `'repetitions'`: 제공되면 재생 반복 횟수를 변경합니다. 이 매개변수를 생략하면 `PsychPortAudio('Start')` 함수에서 지정한 `'repetitions'` 값이 유지됩니다. 자세한 의미는 `'Start'` 함수의 설명을 참고하십시오.
- `'stopTime'`: `'Start'` 함수의 `'stopTime'` 매개변수를 선택적으로 재정의(override)합니다. 자세한 설명은 `'Start'` 함수를 참고하십시오.

### 관련 항목 (See also)

[Open](PsychPortAudio-Open.md)
