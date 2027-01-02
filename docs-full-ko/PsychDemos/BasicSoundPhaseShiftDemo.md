# BasicSoundPhaseShiftDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BasicSoundPhaseShiftDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BasicSoundPhaseShiftDemo — 위상 이동 사인파 실시간 재생 데모](../../docs/PsychDemos/BasicSoundPhaseShiftDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
BasicSoundPhaseShiftDemo([showit=1][, targetChannel=1])
```

위상 이동(phase shift)을 동적으로 조절하면서 위상 변경 중에도 들리는 잡음(audible artifacts) 없이 위상 이동된 사인파(sine tone)를 재생하는 방법을 시연합니다.

이 데모는 `PsychPortAudio`의 실시간 믹싱(realtime mixing)과 삼각함수 수학을 사용하여, 서로 다른 상대 진폭을 가진 코사인파와 사인파 쌍의 가중합으로부터 원하는 위상의 코사인파를 실시간으로 합성합니다.

사인파는 한 사운드 채널에 배치하고, 동일한 주파수이되 90도 위상 이동된 코사인파는 다른 사운드 채널에 배치합니다. 두 사운드 채널은 각 채널의 상대 볼륨(즉, 진폭이자 믹스 가중치)을 제어하면서 `PsychPortAudio`에 의해 실시간으로 함께 믹싱되며, 이 2채널 가중 믹스의 결과가 실제 사운드카드의 2번 오디오 출력 채널로 출력되어 같은 주파수의 위상 이동된 코사인파가 합성됩니다. 상대 채널 볼륨을 변경하면 불연속성이나 잡음 없이 실시간으로 코사인 출력파의 위상 이동이 변경됩니다. 적절한 상대 볼륨 수준은 원하는 위상 이동 값으로부터 계산되어 내부 하위 함수 `updatePhase()`에서 수학적으로 설정됩니다.

`targetChannel == 1`이면 두 번째 기준 사인파(reference sine wave)가 사운드카드의 1번 오디오 채널로 출력되므로, 두 개의 스피커/변환기(transducer)를 구동하여 한쪽이 다른 쪽에 대해 위상 이동된 사인파를 출력하도록 할 수 있습니다. 테스트 목적으로 `targetChannel == 2`로 설정하면 기준 사인파와 위상 이동된 코사인파를 모두 출력 스피커 2번 채널로 함께 믹싱하여 기준 사인파와 위상 이동 사인파 간의 보강/상쇄 간섭(constructive / destructive interference)을 시뮬레이션할 수 있습니다. `showit == 1`로 설정하면 두 사운드카드 채널로 전송되는 오디오 신호를 캡처하여 설명 및 기본 디버깅 목적으로 Psychtoolbox 온스크린 창(onscreen window)에 시각화합니다. 실제 청각 실험을 수행하려면 `targetChannel == 1`을 사용하고 외부 마이크와 오실로스코프(oscillograph)로 `PsychPortAudio`, Psychtoolbox 및 컴퓨터와 독립적으로 올바른 오디오 출력을 검증해야 합니다.

이 기능의 한 활용 사례는 다음 링크에 설명된 연구들입니다:
https://psychtoolbox.discourse.group/t/can-i-change-the-phase-of-a-sine-wave-with-psychportaudio/4086

더 구체적으로는 소리의 기도 전도(air conduction)와 골 전도(bone conduction)에 관한 다음과 같은 실험들입니다:

https://www.researchgate.net/publication/6535047_Simultaneous_cancellation_of_air_and_bone_conduction_tones_at_two_frequencies_Extension_of_the_famous_experiment_by_von_Bekesy

여기서 사용된 `pafixedsine` 및 `pashiftsine` 슬레이브 장치에 AM 변조기 슬레이브 장치를 연결하여 신호에 진폭 변조(AM)를 적용하는 방법은 `BasicAMAndMixScheduleDemo`를 살펴보십시오. 적절한 AM 포락선(envelope) 시계열 값을 사용하면 출력 사인파를 게이팅(gating)할 수 있습니다.

이 데모는 유료 지원 요청(paid support request)의 후원으로 제작되었습니다. 감사합니다!

### 사용법 (Usage)

- `ESCAPE` 키를 누르면 데모가 종료됩니다.
- 왼쪽 및 오른쪽 방향키로 위상을 대화식으로 이동할 수 있습니다.

### 선택 매개변수 (Optional parameters)

- `showit`: `1`로 설정하면 실제 출력 신호를 시각화합니다(1번 채널은 빨간색, 2번 채널은 초록색). 출력을 표시하는 `1`이 기본값입니다.
- `targetChannel`: 고정 위상 기준 신호(fixed phase reference signal)를 출력할 채널을 지정합니다. `1` = 1번 채널(기본값). `2` = 2번 채널을 지정하면 항상 2번 채널로 출력되는 위상 이동 신호와 같은 채널로 출력되므로, 두 번째 신호의 위상 이동에 따라 두 신호가 보강 간섭 또는 상쇄 간섭을 보입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/BasicSoundPhaseShiftDemo.m`
