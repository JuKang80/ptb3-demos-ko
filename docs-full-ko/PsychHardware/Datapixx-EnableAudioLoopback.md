# Datapixx('EnableAudioLoopback') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-EnableAudioLoopback
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('EnableAudioLoopback') — 오디오 출력-입력 내부 루프백 켜기](../../docs/PsychHardware/Datapixx-EnableAudioLoopback.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('EnableAudioLoopback');
```

오디오 출력에서 오디오 입력으로 이어지는 내부 루프백(loopback)을 활성화합니다. 이로 인해 현재 오디오 출력 시스템에서 재생 중인 소리가 오디오 입력 시스템에서 수집됩니다. 이 편리한 기능은 오디오 입력 소프트웨어를 개발할 때 유용합니다.

루프백 데이터를 수집할 때는 모든 출력 볼륨과 입력 게인(gain) 설정이 무시된다는 점에 유의하십시오. 수집된 데이터는 원본 출력 데이터와 완전히 동일한 값을 갖습니다.

예시는 `DatapixxMicrophone*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`InitAudio`, `DisableAudioLoopback`, `SetMicrophoneSchedule`, `GetMicrophoneStatus`
