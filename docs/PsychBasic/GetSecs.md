# GetSecs — 고정밀 실시간 시각 조회

> 📘 원문 번역본: [GetSecs — 원문 충실 번역](../../docs-full-ko/PsychBasic/GetSecs.md)

운영체제에서 사용 가능한 최고 정밀도의 실시간 시계(realtime clock)를 이용해 현재 시각을 초 단위로 반환합니다. 주로 두 시점의 차이로 경과 시간이나 반응시간을 계산합니다.

## 자주 쓰는 예시

```matlab
startTime = GetSecs;                            % 자극 제시 등 기준 시각 기록
WaitSecs(0.5);                                  % 0.5초 대기
elapsedSecs = GetSecs - startTime;              % 경과 시간(초) 계산
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | 보조 하위 명령 (`'Version'`: 버전 정보 출력, `'AllClocks'`: 지원하는 모든 시계 시각 반환) | 현재 고정밀 시각(초) 반환 |

## 주의할 점

- 반환값의 0 기준점(zero point)은 운영체제마다 다르므로 절대 시각으로 해석하지 않고 두 시점의 차이(`endTime - startTime`)만 사용합니다.
- MATLAB에서 MEX·M 파일을 처음 호출할 때는 디스크 로드에 수백 밀리초가 걸리므로, 정밀 타이밍 구간 전에 사용할 함수를 미리 한 번 호출하고 필요한 변수를 사전 할당합니다.
- Windows는 고성능 카운터(`QueryPerformanceCounter`, 마이크로초 단위)를 사용하되 결함 감지 시 밀리초 단위의 `timeGetTime`으로 대체됩니다(정밀 점검은 `GetSecsTest` 참고). macOS(`mach_absolute_time`)와 Linux(`gettimeofday`)는 마이크로초 이상 해상도를 제공합니다.

---
<sub>출처: [psychtoolbox.org/docs/GetSecs](https://psychtoolbox.org/docs/GetSecs) · 확인: 2026-12-22 · 관련: [WaitSecs](WaitSecs.md), [GetSecsTick](GetSecsTick.md), [GetSecsTest](../PsychTests/GetSecsTest.md)</sub>
