# Datapixx('StartAudioSchedule') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-StartAudioSchedule
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('StartAudioSchedule') — 오디오 파형 재생 스케줄 시작](../../docs/PsychHardware/Datapixx-StartAudioSchedule.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('StartAudioSchedule');
```

오디오 파형 재생 스케줄 실행을 시작합니다. 실제 하드웨어 스케줄은 다음 `RegWr*` 명령에 의해 개시되며, 그 후 첫 번째 파형 샘플은 `SetAudioSchedule`에서 지정한 `scheduleOnset` 시간이 지난 뒤 재생됩니다.

`StartAudioSchedule`을 호출할 때마다 그 전에 반드시 `SetAudioSchedule`을 호출해야 합니다(즉, `StartAudioSchedule`을 여러 번 호출하려면 각 호출마다 별도의 `SetAudioSchedule` 호출이 필요합니다).

예시는 `DatapixxSimonGame`, `DatapixxAudio*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`InitAudio`, `SetAudioSchedule`, `StopAudioSchedule`, `GetAudioStatus`
