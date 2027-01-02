# LoadGenerator — CPU 인위적 부하 생성 보조 함수

> 📘 원문 번역본: [LoadGenerator — 원문 충실 번역](../../docs-full-ko/PsychTests/LoadGenerator.md)

빈 `while` 루프를 가능한 한 빠르게 반복 실행해 인위적인 CPU 부하를 만드는 타이밍 테스트 보조 함수입니다.

## 자주 쓰는 예시

```matlab
LoadGenerator;     % 최대 CPU 부하 생성 (CTRL+C로 중단)
LoadGenerator(2);  % 매 반복마다 2 ms씩 CPU를 양보해 부하 강도 완화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `yieldmsecs` | 각 루프 반복마다 CPU를 양보할 시간(ms). `0`보다 크면 부하 강도를 낮춤 | `0` (양보 없이 최대 부하) |

## 주의할 점

- 고부하 환경에서 화면 `Flip` 타이밍 안정성을 점검할 때 `FlipTimingWithRTBoxPhotoDiodeTest` 등과 함께 실행하는 용도입니다.
- 무한 루프로 동작해 스스로 반환하지 않으므로 테스트가 끝나면 반드시 `CTRL+C`를 눌러 중단해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/LoadGenerator.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/LoadGenerator](https://psychtoolbox.org/docs/LoadGenerator) · 확인: 2026-12-25 · 관련: [FlipTimingWithRTBoxPhotoDiodeTest](FlipTimingWithRTBoxPhotoDiodeTest.md), [OSSchedulingAccuracyTest](OSSchedulingAccuracyTest.md), [VBLSyncTest](VBLSyncTest.md)</sub>
