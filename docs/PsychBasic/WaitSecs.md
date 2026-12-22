# WaitSecs

- **원문 URL**: https://psychtoolbox.org/docs/WaitSecs
- **확인 날짜**: 2026-12-22
- **번역 범위**: 공식 `WaitSecs` 문서 전체 요약·재구성 (3가지 호출 형식, 정밀도·`PAUSE` 비교, 타이밍 조언, OS별 동작 및 제약). 단, `'YieldSecs'`의 구체적 오차 수치와 최신 OS 버전별 내부 구현 변경 여부는 원문 미기재(`미확인`).

## 개요

`WaitSecs`는 지정한 시간(초) 동안 또는 특정 시스템 시각까지 고정밀 대기를 수행합니다. 선택적 반환값 `realWakeupTimeSecs`는 대기가 끝난 실제 시스템 시각으로, `WaitSecs` 직후 `GetSecs`를 호출하는 것과 같지만 호출 오버헤드와 시간 드리프트를 줄여 줍니다.

## 호출 문법

```matlab
[realWakeupTimeSecs] = WaitSecs(waitPeriodSecs);              % 최소 waitPeriodSecs초 동안 정밀 대기
[realWakeupTimeSecs] = WaitSecs('UntilTime', whenSecs);       % 최소 whenSecs 시각까지 대기 (무드리프트)
[realWakeupTimeSecs] = WaitSecs('YieldSecs', waitPeriodSecs); % 최소 waitPeriodSecs초 동안 느슨하게 대기
```

- **구간 대기 (`WaitSecs(s)`)**: `s`초 동안 정밀하게 대기합니다.
- **절대 시각 대기 (`WaitSecs('UntilTime', when)`)**: 특정 구간 대신 목표 시각 `when`까지 대기하므로 오차가 누적되지 않는 무드리프트(drift-free) 방식이며, 일정 간격을 반복 대기할 때도 적합합니다.
- **느슨한 대기 (`WaitSecs('YieldSecs', waitPeriodSecs)`)**: 정밀도 요구가 낮을 때 최소 `waitPeriodSecs`초 동안 대기합니다.

## 정밀도 및 `PAUSE`와의 비교

- 타이밍 정밀도는 컴퓨터 모델에 따라 달라지지만, 잘 설정된 시스템에서 스크립트를 실시간 우선순위(`Priority` 참고)로 잘 작성해 실행하면 약 **1밀리초(1 millisecond)** 수준까지 정확합니다.
- MATLAB 내장 `PAUSE(s)` 명령과 유사하지만 `WaitSecs(s)`가 훨씬 정확합니다. 반면 `PAUSE`는 `'ON'`/`'OFF'`로 켜고 끌 수 있어 스크립트 제어에 유용한 측면이 있습니다.

## 타이밍 측정 전 주의사항 (TIMING ADVICE)

- MEX 함수나 M 파일을 처음 실행할 때 MATLAB이 디스크에서 불러오는 데 **수백 밀리초(several hundred milliseconds)**가 소요되며, 변수 할당에도 시간이 듭니다.
- 타이밍 측정 시작 전에 사용할 함수들을 미리 호출해 로드하고 변수를 사전 할당해야 합니다. MEX 파일은 디렉터리 변경이나 `CLEAR MEX` 전까지, M 파일과 변수는 `clear` 전까지 메모리에 남습니다.

## 운영체제별 동작 및 주의사항

### macOS (원문 표기: OS X)
- 항상 고정밀 uptime 시계를 사용합니다.
- 대기 시간 동안 메인 MATLAB 스레드를 슬립시켜 다른 프로세스에 CPU 시간을 양보하므로, 모든 `Priority` 설정에서 안전하게 사용할 수 있습니다.
- 원문 그대로: `WaitSecs`는 `OX MATLAB <ctrl>-C break key sequenece`를 무시합니다.
- **[역주]** 원문에 `"OX"`(OS X의 오타)와 `"sequenece"`(`sequence`의 오타)가 있습니다. OS X용 MATLAB에서 대기 중 `<Ctrl>-C` 중단 키가 먹히지 않으므로 과도하게 긴 대기 시간을 넘기지 않도록 주의해야 합니다.

### Windows
- Pentium 이상 CPU의 고성능 하드웨어 카운터를 읽는 `QueryPerformanceCounter()`를 사용합니다.
- 원문 그대로: `WaitSecs`는 `Win MATLAB <ctrl>-C break key sequenece`를 무시합니다.
- **[역주]** 원문에 `"sequenece"`(`sequence`의 오타)가 있습니다. Windows용 MATLAB에서도 대기 중 `<Ctrl>-C` 중단 키가 무시됩니다.

### Linux
- POSIX 실시간 고정밀 타이밍 기능인 `clock_nanosleep(CLOCK_RT,...)`을 사용합니다.
- 대기 중 메인 MATLAB 스레드를 슬립시켜 다른 프로세스에 CPU 시간을 양보하며, 모든 `Priority` 설정에서 안전합니다.
- 원문 그대로: 최신 `2.6.x` 커널 사용이 권장되며, `Ubuntu 7.1` 같은 최신 배포판에서는 저지연 소프트 실시간(preempt) 커널이나 RTLinux·RTAI 같은 하드 실시간 커널을 쉽게 설치해 더 높은 타이밍 정밀도를 얻을 수 있습니다.
- **[역주]** 원문에 `CLOCK_RT`로 표기되어 있으나 실제 POSIX 표준 클록 상수는 `CLOCK_REALTIME`(또는 `CLOCK_MONOTONIC`)입니다. 또한 `Ubuntu 7.1`은 2007년 10월판 `Ubuntu 7.10`의 오기로 보이며 현재 기준으로는 오래된 배포판 예시입니다.

## 원문 미확인 사항

- `'YieldSecs'` 모드의 구체적 허용 오차 범위 및 슬립 동작 상세: `미확인`
- Windows 환경에서 `WaitSecs` 대기 중 CPU 양보(sleep) 여부와 바쁜 대기(busy-wait) 임계값: `미확인`
- 최신 macOS/Windows/Linux 버전에서의 세부 동작 변경 사항: `미확인`

## 관련 함수

- `GetSecs`, `GetSecsTick`, `GetTicks`, `WaitTicks`, `PAUSE`
