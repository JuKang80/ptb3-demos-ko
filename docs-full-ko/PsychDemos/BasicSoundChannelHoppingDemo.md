# BasicSoundChannelHoppingDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BasicSoundChannelHoppingDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BasicSoundChannelHoppingDemo — 다채널 오디오 출력 순회 데모](../../docs/PsychDemos/BasicSoundChannelHoppingDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
BasicSoundChannelHoppingDemo([nrChannels][, device])
```

출력용으로 다채널 사운드 카드를 연 뒤, 오디오 슬레이브 장치(audio slave devices)를 사용하여 모노 비프음(mono beep tone)을 각 오디오 출력 채널에 차례대로 출력함으로써 사운드 카드의 모든 스피커/출력 채널을 "스위핑(sweeping)" 또는 "호핑(hopping)"합니다.

종료하려면 아무 키나 길게 누르십시오.

### 선택 매개변수 (Optional parameters)

- `nrChannels`: 순회할 채널 개수입니다. `device`를 생략하면 `nrChannels`개의 출력 채널을 가진 첫 번째 적합한 오디오 장치를 열려고 시도합니다.
- `device`: 선택할 사운드 장치 인덱스입니다. 생략하면 `nrChannels`와 일치하는 `device`를 선택하며, `nrChannels`와 `device`를 모두 생략하면 첫 번째 오디오 장치를 선택합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/BasicSoundChannelHoppingDemo.m`
