# Datapixx('StartPropixxTScopeSchedule') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-StartPropixxTScopeSchedule
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('StartPropixxTScopeSchedule') — T-Scope 스케줄 시작](../../docs/PsychHardware/Datapixx-StartPropixxTScopeSchedule.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('StartPropixxTScopeSchedule');
```

PROPixx T-Scope 스케줄 실행을 시작합니다. 실제 하드웨어 스케줄은 다음 `RegWr*` 명령에 의해 개시되며, 그 후 첫 번째 T-Scope 이미지가 `SetPropixxTScopeSchedule`에서 지정한 `scheduleOnset` 시간이 지난 뒤에 커버 페이지(cover page)를 대체합니다.

`StartPropixxTScopeSchedule`을 호출할 때마다 반드시 그에 앞서 `SetPropixxTScopeSchedule`을 호출해야 합니다(즉, `StartPropixxTScopeSchedule`을 여러 번 호출하는 경우 각 호출마다 별도의 `SetPropixxTScopeSchedule` 호출이 필요합니다).

예시는 `Propixx10kHzTScopeDemo.m`을 참고하십시오.

### 관련 항목 (See also)

`SetPropixxTScopeSchedule`, `StopPropixxTScopeSchedule`, `EnablePropixxTScope`, `EnablePropixxTScopePrepRequest`, `WritePropixxTScopePages`
