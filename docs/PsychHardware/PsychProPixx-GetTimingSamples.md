# PsychProPixx('GetTimingSamples') — Flip 타임스탬프 벡터 가져오기

ProPixx 고속 표시 모드에서 누적된 화면 Flip 타임스탬프들을 벡터로 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
samples = PsychProPixx('GetTimingSamples');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 수집된 Flip 타임스탬프 벡터 반환 | — |

## 주의할 점

- Linux의 오프라인 비차단 모드(`flipmethod=2`)에서는 모든 제시의 전체 샘플을 반환하며, 모든 OS의 `flipmethod=0` 또는 `1`에서는 최근 최대 1,200개 샘플을 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychProPixx](https://psychtoolbox.org/docs/PsychProPixx) · 확인: 2026-12-25 · 관련: [PsychProPixx](PsychProPixx.md), [PsychProPixx('SetupFastDisplayMode')](PsychProPixx-SetupFastDisplayMode.md), [PsychProPixx('DisableFastDisplayMode')](PsychProPixx-DisableFastDisplayMode.md)</sub>
