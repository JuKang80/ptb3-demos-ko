# BasicAMAndMixScheduleDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BasicAMAndMixScheduleDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BasicAMAndMixScheduleDemo — 소리 스케줄·볼륨·AM·믹싱 데모](../../docs/PsychDemos/BasicAMAndMixScheduleDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
BasicAMAndMixScheduleDemo([device])
```

소리 스케줄(sound schedules), 볼륨 제어(volume controls), 진폭 변조(amplitude modulation), 그리고 여러 음성의 오디오 믹싱(audio mixing)에 대한 기본 사용법을 시연합니다.

### 사용법 (Usage)

```matlab
BasicAMAndMixScheduleDemo([device]);
```

소리 스케줄의 더 고급 사용법이나 다른 활용법은 `BasicSoundScheduleDemo`를 참조하십시오. 믹싱, 변조기(modulators) 및 기타 기능의 더 고급 사용법은 `BasicMultiTrackAudioRecorderDemo`를 참조하십시오.

이 데모는 마스터-슬레이브(master-slave) 오디오 장치를 사용하여 여러 음성을 재생하고 여러 소리를 함께 믹싱하는 방법을 보여 줍니다. 슬레이브별 볼륨과 마스터 볼륨을 수동으로 제어하는 방법, 서로 다른 슬레이브 오디오 장치에 AM 진폭 변조를 적용하는 방법, 그리고 서로 다른 장치와 AM 변조를 동기화하는 방법을 시연합니다. 또한 소리 스케줄을 사용하여 서로 다른 소리 간에 정밀한 타이밍을 유지하는 반복 사운드 시퀀스를 구현하는 방법도 보여 줍니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/BasicAMAndMixScheduleDemo.m`
