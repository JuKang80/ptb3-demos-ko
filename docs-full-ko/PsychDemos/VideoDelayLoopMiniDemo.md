# VideoDelayLoopMiniDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/VideoDelayLoopMiniDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [VideoDelayLoopMiniDemo — 지연 시각 피드백 데모](../../docs/PsychDemos/VideoDelayLoopMiniDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
VideoDelayLoopMiniDemo([delayframes = 0][, duration = 30][, roi][, firewireBasler = 0]);
```

카메라 + 디스플레이 조합을 통한 지연 시각 피드백(delayed visual feedback)을 위해 `PsychVideoDelayLoop()` 함수를 가장 단순하게 사용하는 방법을 시연합니다.

`'delayframes'` == 캡처 프레임 단위의 요청 지연 시간: `0` = 최소 지연(즉 0 지연을 요청하여, 사용 중인 카메라 + 디스플레이 조합이 낼 수 있는 최소 지연을 얻습니다).

이 데모는 보정(calibrate)을 위해 약간의 시작 시간을 거친 뒤 30초 동안 시각 피드백을 제공하고 종료합니다(초 단위로 다른 `'duration'`을 지정하지 않은 경우).

`'firewireBasler'`의 기본값은 0입니다. `1`로 설정하면 Basler A602f IIDC-1394 호환 FireWire 카메라에 맞춰 설정합니다.

내장 iSight 카메라가 탑재된 MacOS/X Intel MacBookPro에서 테스트되었습니다. 그러나 이 루틴은 원래 GNU/Linux용으로 개발·테스트·최적화되었으므로 다른 운영체제에서는 기능, 유연성 및 성능이 제한적입니다. Apple 내장 iSight 같은 USB 카메라의 고유 지연 시간은 상당히 길기 때문에 저지연 피드백 용도로는 진지하게 사용하기 어렵습니다. 낮은 지연 시간을 원한다면 좋은 IIDC FireWire 카메라를 선택하십시오. 정말 낮은 지연 시간과 최적의 제어를 원한다면 Linux를 사용하십시오.

이 데모는 개념 증명(proof of concept)일 뿐입니다. 주의해서 사용하십시오!

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/VideoDelayLoopMiniDemo.m`
