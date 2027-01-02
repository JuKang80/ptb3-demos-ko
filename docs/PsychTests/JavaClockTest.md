# JavaClockTest — Java 시계와 GetSecs 시계 차이 테스트

> 📘 원문 번역본: [JavaClockTest — 원문 충실 번역](../../docs-full-ko/PsychTests/JavaClockTest.md)

`java.lang.System.currentTimeMillis()` 시계와 `GetSecs` 시계 사이의 시간 어긋남(드리프트)을 일정 간격으로 샘플링해 비교하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
clockDiffs = JavaClockTest;     % 기본 3분 동안 1분 간격으로 시계 차이 측정
clockDiffs = JavaClockTest(5);  % 5분 동안 측정해 차이 결과 반환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `testDurationMinutes` | 1분 간격으로 두 시계의 차이를 측정할 총 테스트 시간(분) | `3` |

## 주의할 점

- `GetChar`가 Java 시계를 사용하는 환경에서 Java 시계와 `GetSecs` 기준 시계가 얼마나 어긋나는지 대조하는 용도입니다.
- GNU Octave에서는 Java 시계 테스트가 의미 없으므로 즉시 `0`을 반환하고 종료하며, MATLAB에서는 시작 전 명령 창에서 진행 여부(`y`/`n`)를 확인합니다.
- 각 샘플링 구간 동안 일시적으로 높은 `Priority`로 전환해 측정합니다. 파일 위치는 `Psychtoolbox/PsychTests/JavaClockTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/JavaClockTest](https://psychtoolbox.org/docs/JavaClockTest) · 확인: 2026-12-25 · 관련: [GetChar](../PsychBasic/GetChar.md), [GetSecs](../PsychBasic/GetSecs.md), [WaitSecs](../PsychBasic/WaitSecs.md), [GetCharTest](GetCharTest.md)</sub>
