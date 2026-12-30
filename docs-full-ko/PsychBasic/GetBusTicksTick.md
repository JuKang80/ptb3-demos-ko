# GetBusTicksTick — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetBusTicksTick
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetBusTicksTick — OS X 시스템 버스 틱 주기 조회](../../docs/PsychBasic/GetBusTicksTick.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
busTickPeriod = GetBusTicksTick
```

### OS X

`GetBusTicks` 시계의 주기(period)를 반환합니다. `GetBusTicks` 시계의 주기는 CPU 모델과 클럭 속도에 따라 달라집니다. 표준 단위인 초(seconds)로 신뢰할 수 있는 고정밀 타이밍을 측정하려면 `GetBusTicks` 대신 `GetSecs`를 사용합니다.

`GetBusTicksTick`은 `GetBusTicks` 시계의 주기를 반환합니다. 해당 주파수는 `Screen('Computer')`가 반환하는 구조체의 `hw.busfreq` 필드에서 확인할 수 있습니다.

### OS 9

`GetBusTicksTick`은 OS 9에는 존재하지 않습니다.

### WINDOWS

`GetBusTicksTick`은 Windows에는 존재하지 않습니다.

---

### 관련 항목 (See also)

`GetBusTicks`, `GetSecs`, `GetSecsTick`, `Screen('Computer')`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/GetBusTicksTick.m`
