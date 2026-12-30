# GetTicks — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetTicks
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetTicks — 시스템 시작 이후 경과 틱 수 조회](../../docs/PsychBasic/GetTicks.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
ticks = GetTicks
```

시스템 시작 이후 경과한 시스템 틱(system ticks) 수를 반환합니다. 1틱은 1/60.15초입니다.

더 정밀한 시간 측정을 위해서는 `GetSecs` 또는 `WaitSecs`를 사용합니다.

**타이밍 조언 (TIMING ADVICE):** MEX 함수나 M 파일에 처음 접근할 때 MATLAB은 디스크에서 이를 불러오는 데 수백 밀리초가 걸립니다. 변수를 할당하는 데도 시간이 걸립니다. 보통은 시간 측정을 시작하기 전에 사용할 모든 함수를 미리 불러오고 사용할 모든 변수를 미리 할당해 두어 이러한 지연이 시간 측정에 포함되지 않도록 하는 것이 좋습니다. MEX 파일은 플러시하기 전까지(예: 디렉터리를 변경하거나 `CLEAR MEX`를 호출하기 전까지) 메모리에 로드된 상태로 유지됩니다. M 파일과 변수는 `clear`로 지우기 전까지 메모리에 유지됩니다.

---

### 관련 항목 (See also)

`WaitTicks`, `GetTicksTick`, `GetSecs`, `GetSecsTick`, `WaitSecs`, `GetChar`, `GetBusTicks`, `GetBusTicksTick`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/GetTicks.m`
