# Datapixx('StopAudioSchedule') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-StopAudioSchedule
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('StopAudioSchedule') — 오디오 파형 재생 스케줄 중지](../../docs/PsychHardware/Datapixx-StopAudioSchedule.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('StopAudioSchedule');
```

오디오 파형 재생 스케줄 실행을 중지합니다. 실제 하드웨어 스케줄은 다음 `RegWr*` 명령에 의해 종료됩니다.

`SetAudioSchedule`에서 `maxScheduleFrames`에 0이 아닌 값을 지정했다면, `StopAudioSchedule`을 호출하지 않아도 스케줄이 자동으로 종료되도록 둘 수 있습니다.

예시는 `DatapixxAudio*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`InitAudio`, `SetAudioSchedule`, `StartAudioSchedule`, `GetAudioStatus`
