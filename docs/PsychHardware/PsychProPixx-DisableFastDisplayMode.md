# PsychProPixx('DisableFastDisplayMode') — 고속 표시 모드 끄기

ProPixx 고속 표시 모드를 비활성화하고 내부 상태 변수를 초기화하며, 선택적으로 프레임 제시 시간과 GPU 렌더링 시간 그래프를 출력하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychProPixx('DisableFastDisplayMode', 1);  % 모드 종료 및 타임스탬프 그래프 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `plottimestamps` | `1`이면 프레임 제시 소요 시간 및 GPU 벤치마크 결과 그래프 출력 | `0` |

## 주의할 점

- `SetupFastDisplayMode`에서 `dogpumeasure=1`로 GPU 측정을 켜 두었으면 `plottimestamps=1` 호출 시 GPU 렌더 시간도 함께 그래프로 확인할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychProPixx](https://psychtoolbox.org/docs/PsychProPixx) · 확인: 2026-12-25 · 관련: [PsychProPixx](PsychProPixx.md), [PsychProPixx('SetupFastDisplayMode')](PsychProPixx-SetupFastDisplayMode.md), [PsychProPixx('GetTimingSamples')](PsychProPixx-GetTimingSamples.md)</sub>
