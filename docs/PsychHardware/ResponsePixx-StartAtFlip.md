# ResponsePixx('StartAtFlip') — Flip에 동기화해 버튼 반응 수집 시작 예약

향후 실행될 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')`의 시각 자극 시작 시점에 정확히 동기화해 ResponsePixx 버튼 로깅과 조명 변경을 예약하는 명령입니다.

## 자주 쓰는 예시

```matlab
ResponsePixx('StartAtFlip', [], 1, [1 1 0 0 0], 0.8);  % 다음 Flip에서 로그 초기화 후 수집 시작
vbl = Screen('Flip', window);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `flipCount` | 수집을 시작할 대상 Flip 번호(`PsychDataPixx('FlipCount')` 기준; `0` 또는 `[]`은 다음 Flip) | 다음 Flip |
| `clearLog` | `1`이면 새 수집 시작 전 기존 버튼 로그 삭제 | `0` |
| `buttonLightState` | 버튼별 조명 켜기/끄기 벡터(예: `[0 1 0 0 1]`) | 기존 조명 상태 유지 |
| `buttonLightIntensity` | 버튼 조명 밝기(`0.0`~`1.0`) | 기존 밝기 유지 |

## 주의할 점

- 실제 수집 시작이 미래 Flip 시점에 일어나므로 타임스탬프를 반환하지 않습니다.
- `'StartAtFlip'`/`'StopAtFlip'`과 `'StartNow'`/`'StopNow'`는 같은 스크립트에서 섞어 쓰지 않는 것이 권장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/ResponsePixx](https://psychtoolbox.org/docs/ResponsePixx) · 확인: 2026-12-25 · 관련: [ResponsePixx](ResponsePixx.md), [ResponsePixx('StopAtFlip')](ResponsePixx-StopAtFlip.md), [ResponsePixx('StartNow')](ResponsePixx-StartNow.md), [PsychDataPixx('FlipCount')](PsychDataPixx-FlipCount.md)</sub>
