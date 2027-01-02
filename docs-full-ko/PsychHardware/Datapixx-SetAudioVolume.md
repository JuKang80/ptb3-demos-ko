# Datapixx('SetAudioVolume') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetAudioVolume
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetAudioVolume') — 오디오 재생 볼륨 설정](../../docs/PsychHardware/Datapixx-SetAudioVolume.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetAudioVolume', volume [, source=0]);
```

오디오 재생 볼륨을 설정합니다.

- `volume`: 두 개의 열 또는 단일 열을 가질 수 있습니다. 두 개의 열이 있는 경우, 첫 번째 열은 Datapixx Audio Out 3.5mm 스테레오 잭의 볼륨을 지정하고 두 번째 열은 Datapixx 내부 스피커의 볼륨을 지정합니다. `volume` 인자에 단일 열만 있는 경우에는 스테레오 잭과 내부 스피커 모두의 볼륨을 설정합니다. `volume` 인자는 두 개의 행 또는 단일 행을 가질 수도 있습니다. 두 개의 행이 있는 경우, 첫 번째 행은 왼쪽 귀 채널의 볼륨을 지정하고 두 번째 행은 오른쪽 귀 채널의 볼륨을 지정합니다. `volume` 인자에 단일 행만 있는 경우에는 왼쪽 귀와 오른쪽 귀 모두의 볼륨을 설정합니다.

`source` 인자는 `0` 또는 `1`일 수 있습니다. 기본값(`0`)은 코드에서 직접 볼륨을 변경합니다. `source`를 `1`로 설정하면 `DATAPixx`가 오디오 파형의 볼륨을 증폭합니다.

스피커를 음소거(mute)해야 하는 경우 `source`를 `0`으로 설정한 상태에서 음소거해야 합니다.

### 관련 항목 (See also)

`InitAudio`, `WriteAudioBuffer`, `StartAudioSchedule`, `StopAudioSchedule`, `GetAudioStatus`
