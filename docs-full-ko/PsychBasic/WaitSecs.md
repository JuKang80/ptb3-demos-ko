# WaitSecs — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/WaitSecs
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [WaitSecs — 지정 시간 또는 목표 시각까지 고정밀 대기](../../docs/PsychBasic/WaitSecs.md)

---

##### Psychtoolbox > WaitSecs

### WaitSecs — 시간 지정 대기 (Timed waits)

```matlab
[realWakeupTimeSecs] = WaitSecs(waitPeriodSecs);              -- 최소 'waitPeriodSecs'초 동안 대기합니다. 정밀하게 대기하려 시도합니다.
[realWakeupTimeSecs] = WaitSecs('UntilTime', whenSecs);       -- 최소 시각 'whenSecs'까지 대기합니다.
[realWakeupTimeSecs] = WaitSecs('YieldSecs', waitPeriodSecs); -- 최소 'waitPeriodSecs'초 동안 대기합니다. 보다 느슨하게 대기합니다.
```

(하위 함수 원문: [`WaitSecs('UntilTime')`](https://psychtoolbox.org/docs/WaitSecs-UntilTime), [`WaitSecs('YieldSecs')`](https://psychtoolbox.org/docs/WaitSecs-YieldSecs))

선택적 반환값 `'realWakeupTimeSecs'`는 `WaitSecs` 호출 뒤에 `realWakeupTimeSecs = GetSecs;`를 실행한 것과 마찬가지로 `WaitSecs`가 대기를 마친 실제 시스템 시각입니다. 이는 자주 함께 쓰이는 명령 조합의 편의를 제공하고 호출 오버헤드와 드리프트(drift)를 약간 줄이기 위해 제공됩니다.

```matlab
wakeup = WaitSecs(s)
```

높은 정밀도로 `"s"`초 동안 대기합니다. 타이밍 정밀도는 컴퓨터 모델에 따라 다르지만, 잘 구성된 시스템에서 스크립트가 실시간 우선순위(`help Priority` 참고)로 실행되고 잘 작성되어 있다면 약 1밀리초 수준까지 정확합니다.

`WaitSecs`는 `WaitSecs(s); wakeup = GetSecs;`를 실행하는 것과 동일하게, 더 적은 오버헤드로 `"wakeup"` 시점의 시각을 초 단위로 선택적으로 반환합니다.

`WaitSecs(s)`는 MATLAB의 내장 `PAUSE(s)` 명령과 유사합니다. `WaitSecs(s)`의 장점은 훨씬 더 정확하다는 점입니다. 다만 `PAUSE`는 `'ON'`과 `'OFF'`로 켜고 끌 수 있어 스크립트에서 유용합니다.

또한 특정 시간 간격 동안 대기하는 대신 특정 시각 `'when'`에 도달할 때까지 대기하도록 `WaitSecs`를 사용할 수도 있습니다. 이 방식은 오차가 누적되지 않으므로, 주어진 간격 동안 대기하는 용도에도 적합한 무드리프트(drift-free) 접근법입니다.

```matlab
wakeup = WaitSecs('UntilTime', when);
```

**타이밍 조언 (TIMING ADVICE):** 어떤 MEX 함수나 M 파일에 처음 접근할 때 MATLAB은 디스크에서 이를 불러오는 데 수백 밀리초가 걸립니다. 변수를 할당하는 데도 시간이 걸립니다. 보통은 타이밍 측정을 시작하기 전에 사용할 모든 함수가 메모리에 로드되어 있고 사용할 모든 변수가 할당되어 있도록 하여 이러한 지연이 타이밍 측정에 포함되지 않도록 하는 것이 좋습니다. MEX 파일은 플러시하기 전까지(예: 디렉터리를 변경하거나 `CLEAR MEX`를 호출하기 전까지) 로드된 상태로 유지됩니다. M 파일과 변수는 `clear`로 지우기 전까지 메모리에 유지됩니다.

### OS X

`WaitSecs`는 항상 고정밀 가동 시간 시계(uptime clock)를 사용합니다. 주어진 대기 기간 동안 주 MATLAB 스레드를 슬립(sleep) 상태로 두어 대기 중 다른 프로세스에 CPU 시간을 양보합니다. 이제 `WaitSecs`는 어떤 우선순위 설정에서도 안전하게 사용할 수 있습니다.

`WaitSecs`는 OS X MATLAB의 `<ctrl>-C` 중단 키 시퀀스를 무시합니다.

### WINDOWS

`WaitSecs`는 Windows의 `QueryPerformanceCounter()` 호출을 사용하며, 이는 Pentium 이상 CPU의 고성능 하드웨어 카운터를 읽습니다.

`WaitSecs`는 Windows MATLAB의 `<ctrl>-C` 중단 키 시퀀스를 무시합니다.

### Linux

`WaitSecs`는 항상 POSIX 실시간 고정밀 타이밍 기능(`clock_nanosleep(CLOCK_RT, ...)`)을 사용합니다. 주어진 대기 기간 동안 주 MATLAB 스레드를 슬립 상태로 두어 대기 중 다른 프로세스에 CPU 시간을 양보합니다. 이제 `WaitSecs`는 어떤 우선순위 설정에서도 안전하게 사용할 수 있습니다.

참고(NB.): 최신 2.6.x 커널 사용을 권장하며, Ubuntu 7.1 같은 많은 최신 배포판은 더 높은 타이밍 정밀도를 위한 특수 저지연 소프트 실시간(preempt) 커널이나 RTLinux 또는 RTAI 같은 하드 실시간 커널을 설치하는 옵션을 제공합니다. 이는 마우스 클릭 몇 번과 몇 분의 대기만으로 손쉽게 설치할 수 있습니다.

---

### 관련 항목 (See also)

`GetSecs`, `GetSecsTick`, `GetTicks`, `WaitTicks`, `PAUSE`
