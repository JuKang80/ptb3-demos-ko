# ResponsePixx('StartNow') — 버튼 반응 수집 즉시 시작

가능한 최소 지연으로 ResponsePixx 버튼 로깅을 즉시 시작하고 선택적으로 로그 초기화 및 버튼 조명을 설정한 뒤 시작 타임스탬프를 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
[startTimeBox, startTimeGetSecs] = ResponsePixx('StartNow', 1, [0 1 0 0 1], 0.5);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `clearLog` | `1`이면 수집 시작 전 기존 저장 로그를 모두 비움 | `0` |
| `buttonLightState` | 버튼별 조명 온/오프 벡터(예: `[0 1 0 0 1]`은 2·5번만 켬) | 기존 상태 유지 |
| `buttonLightIntensity` | 버튼 조명 밝기(`0.0`~`1.0`) | 기존 밝기 유지 |

## 주의할 점

- 이미 로깅이 시작된 상태에서도 로그를 비우거나 버튼 조명만 변경할 목적으로 반복 호출할 수 있습니다.
- `startTimeBox`는 DataPixx 시계 기준, `startTimeGetSecs`는 호스트 `GetSecs` 변환값이며, 더 정밀한 사후 변환에는 `PsychDataPixx('BoxsecsToGetsecs')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/ResponsePixx](https://psychtoolbox.org/docs/ResponsePixx) · 확인: 2026-12-25 · 관련: [ResponsePixx](ResponsePixx.md), [ResponsePixx('StopNow')](ResponsePixx-StopNow.md), [ResponsePixx('GetLoggedResponses')](ResponsePixx-GetLoggedResponses.md), [PsychDataPixx('BoxsecsToGetsecs')](PsychDataPixx-BoxsecsToGetsecs.md)</sub>
