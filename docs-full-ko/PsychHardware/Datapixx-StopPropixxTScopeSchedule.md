# Datapixx('StopPropixxTScopeSchedule') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-StopPropixxTScopeSchedule
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('StopPropixxTScopeSchedule') — T-Scope 스케줄 정지](../../docs/PsychHardware/Datapixx-StopPropixxTScopeSchedule.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('StopPropixxTScopeSchedule');
```

PROPixx T-Scope 스케줄 실행을 중지합니다. 실제 하드웨어 스케줄은 다음 `RegWr*` 명령에 의해 종료됩니다.

`SetPropixxTScopeSchedule`에서 `maxScheduleFrames`에 0이 아닌 값을 지정했다면, `StopPropixxTScopeSchedule`을 호출하지 않아도 스케줄이 자동으로 종료되도록 둘 수 있습니다.

예시는 `Propixx10kHzTScopeDemo.m`을 참고하십시오.

### 관련 항목 (See also)

`StartPropixxTScopeSchedule`
