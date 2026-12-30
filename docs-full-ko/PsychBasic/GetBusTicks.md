# GetBusTicks — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetBusTicks
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetBusTicks — OS X 시스템 버스 틱 수 조회](../../docs/PsychBasic/GetBusTicks.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
ticks = GetBusTicks
```

### OS X

시스템 시작 이후 경과한 시스템 버스 틱(system bus ticks) 수를 반환합니다. 버스 틱 시계의 주기는 CPU 모델과 클럭 주파수에 따라 달라집니다. 표준 단위(초)로 신뢰할 수 있는 고정밀 시간 측정을 하려면 대신 `GetSecs`를 사용합니다.

`GetBusTicks`가 반환하는 버스 틱은 `GetTicks`가 반환하는 틱과 다릅니다. `GetBusTicks` 시계는 CPU 클럭에서 직접 파생되어 빠르고 정밀하며, 일반적으로 CPU 속도의 1/10보다 빠릅니다. Allen의 1 GHz G4에서는 `GetBusTicks` 시계가 133 MHz입니다.

`GetTicks` 시계는 느리며 항상 1/60.15초 단위입니다. OS X에서 `GetTicks`는 구식(obsolete)이며 이전 스크립트와의 호환성을 위해서만 제공됩니다.

타이밍 조언(TIMING ADVICE): 어떤 MEX 함수나 M 파일에 처음 접근할 때 MATLAB이 디스크에서 이를 불러오는 데 수백 밀리초가 걸립니다. 변수를 할당하는 데도 시간이 걸립니다. 보통은 타이밍 측정을 시작하기 전에 사용할 모든 함수가 로드되어 있고 사용할 모든 변수가 할당되어 있도록 하여 이러한 지연을 타이밍 측정에서 제외하는 것이 좋습니다. MEX 파일은 (예를 들어 디렉터리를 변경하거나 `CLEAR MEX`를 호출하여) MEX 파일을 플러시하기 전까지 로드된 상태로 유지됩니다. M 파일과 변수는 `clear`로 지우기 전까지 메모리에 유지됩니다.

### OS 9

`GetBusTicks`는 OS 9에는 존재하지 않습니다.

### WINDOWS

`GetBusTicks`는 Windows에는 존재하지 않습니다.

---

### 관련 항목 (See also)

`GetBusTicksTick`, `GetSecs`, `GetSecsTick`, `GetTicks`, `GetTicksTick`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/GetBusTicks.m`
