# Datapixx('DisableAudioLoopback') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-DisableAudioLoopback
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('DisableAudioLoopback') — 오디오 출력-입력 내부 루프백 끄기](../../docs/PsychHardware/Datapixx-DisableAudioLoopback.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('DisableAudioLoopback');
```

오디오 출력에서 오디오 입력으로 이어지는 내부 루프백(loopback)을 비활성화합니다. 이로 인해 오디오 입력은 외부 입력 잭에서 들어오는 소리를 디코딩하게 됩니다.

예시는 `DatapixxMicrophone*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`InitAudio`, `EnableAudioLoopback`, `SetMicrophoneSource`, `SetMicrophoneSchedule`, `GetMicrophoneStatus`
