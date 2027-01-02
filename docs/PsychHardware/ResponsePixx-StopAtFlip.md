# ResponsePixx('StopAtFlip') — Flip에 동기화해 버튼 반응 수집 중지 예약

향후 실행될 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')`의 시각 자극 시작 시점에 정확히 동기화해 ResponsePixx 버튼 로깅 중지와 조명 변경을 예약하는 명령입니다.

## 자주 쓰는 예시

```matlab
ResponsePixx('StopAtFlip', [], 0, [0 0 0 0 0]);  % 다음 Flip에서 수집 중지 및 조명 끄기
vbl = Screen('Flip', window);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `flipCount` | 수집을 중지할 대상 Flip 번호(`0` 또는 `[]`은 다음 Flip) | 다음 Flip |
| `clearLog` | `1`이면 중지 시 기존 저장 로그 삭제 | `0` |
| `buttonLightState` | 버튼별 조명 온/오프 벡터 | 기존 상태 유지 |
| `buttonLightIntensity` | 버튼 조명 밝기(`0.0`~`1.0`) | 기존 밝기 유지 |

## 주의할 점

- 매개변수 규칙은 `ResponsePixx('StartAtFlip')`과 동일하며, `'StartNow'`/`'StopNow'` 명령과 혼용하지 않도록 주의합니다.

---
<sub>출처: [psychtoolbox.org/docs/ResponsePixx](https://psychtoolbox.org/docs/ResponsePixx) · 확인: 2026-12-25 · 관련: [ResponsePixx](ResponsePixx.md), [ResponsePixx('StartAtFlip')](ResponsePixx-StartAtFlip.md), [ResponsePixx('StopNow')](ResponsePixx-StopNow.md)</sub>
