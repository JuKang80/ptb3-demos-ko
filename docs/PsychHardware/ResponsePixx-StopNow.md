# ResponsePixx('StopNow') — 버튼 반응 수집 즉시 중지

가능한 최소 지연으로 ResponsePixx 버튼 반응 수집을 즉시 중단하고, 선택적으로 로그 초기화 및 버튼 조명 변경을 수행한 뒤 중지 타임스탬프를 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
[stopTimeBox, stopTimeGetSecs] = ResponsePixx('StopNow', 0, [0 0 0 0 0]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `clearLog` | `1`이면 중지 시 기존 저장 로그 삭제 | `0` |
| `buttonLightState` | 버튼별 조명 온/오프 벡터 | 기존 상태 유지 |
| `buttonLightIntensity` | 버튼 조명 밝기(`0.0`~`1.0`) | 기존 밝기 유지 |

## 주의할 점

- 로깅이 이미 중지된 상태에서도 로그를 비우거나 버튼 조명 상태만 갱신하기 위해 반복 호출할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/ResponsePixx](https://psychtoolbox.org/docs/ResponsePixx) · 확인: 2026-12-25 · 관련: [ResponsePixx](ResponsePixx.md), [ResponsePixx('StartNow')](ResponsePixx-StartNow.md), [ResponsePixx('StopAtFlip')](ResponsePixx-StopAtFlip.md), [ResponsePixx('Close')](ResponsePixx-Close.md)</sub>
