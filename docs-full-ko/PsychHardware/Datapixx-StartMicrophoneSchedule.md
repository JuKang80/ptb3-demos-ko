# Datapixx('StartMicrophoneSchedule') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-StartMicrophoneSchedule
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('StartMicrophoneSchedule') — 오디오 획득 스케줄 시작](../../docs/PsychHardware/Datapixx-StartMicrophoneSchedule.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('StartMicrophoneSchedule');
```

오디오 획득 스케줄 실행을 시작합니다. 실제 하드웨어 스케줄은 다음 `RegWr*` 명령에 의해 개시되며, 그 후 오디오 입력은 `SetMicrophoneSchedule`에서 지정한 `scheduleOnset` 시간이 지난 뒤에 첫 번째 샘플을 획득합니다.

`StartMicrophoneSchedule`을 호출할 때마다 반드시 그에 앞서 `SetMicrophoneSchedule`을 호출해야 합니다(즉, `StartMicrophoneSchedule`을 여러 번 호출하는 경우 각 호출마다 별도의 `SetMicrophoneSchedule` 호출이 필요합니다).

예시는 `DatapixxMicrophone*Demo` 및 `DatapixxAudioFeedbackDemo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`SetMicrophoneSchedule`, `StopMicrophoneSchedule`, `GetMicrophoneStatus`, `ReadMicrophoneBuffer`
