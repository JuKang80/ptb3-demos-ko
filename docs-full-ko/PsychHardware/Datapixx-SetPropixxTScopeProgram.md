# Datapixx('SetPropixxTScopeProgram') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetPropixxTScopeProgram
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetPropixxTScopeProgram') — T-Scope 마이크로코드 프로그램 전송](../../docs/PsychHardware/Datapixx-SetPropixxTScopeProgram.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetPropixxTScopeProgram', program);
```

PROPixx T-Scope 시스템으로 마이크로코드(microcode) 프로그램을 전송합니다.

인자는 2열로 구성된 배열입니다. 프로그램의 각 행에는 하나의 마이크로코드 명령이 들어갑니다. PROPixx는 최대 1024개의 명령을 지원합니다. 첫 번째 열에는 제시할 프레임 인덱스(frame index)가 들어가며, 두 번째 열에는 해당 프레임을 제시할 횟수가 들어갑니다. 프레임 횟수가 `0`이면 프로그램은 이 마지막 프레임을 계속해서 영구적으로 표시합니다.

### 관련 항목 (See also)

`EnablePropixxTScope`, `SetPropixxTScopeSchedule`, `StartPropixxTScopeSchedule`, `SetPropixxTScopeMode`, `SetPropixxTScopeProgramAddress`
