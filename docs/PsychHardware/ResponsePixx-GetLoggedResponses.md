# ResponsePixx('GetLoggedResponses') — 기록된 버튼 반응 이벤트 가져오기

실행 중인 ResponsePixx 로깅 버퍼에서 기록된 버튼 전이 행렬(`buttonStates`), DataPixx 시계 타임스탬프(`transitionTimesSecs`), 버퍼 언더플로 횟수(`underflows`)를 가져오는 명령입니다.

## 자주 쓰는 예시

```matlab
[buttonStates, transitionTimesSecs, underflows] = ResponsePixx('GetLoggedResponses', 1, 1, 3.0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `numberResponses` | 반환받을 정확한 버튼 상태 전이 횟수 | 현재 버퍼에 쌓인 모든 전이 |
| `blocking` | 요청 개수 미달 시 `1`=충족될 때까지 대기, `0`=즉시 `[]` 반환 | `1` |
| `timeout` | `blocking=1`일 때 최대 대기 시간(초) | `inf` |

## 주의할 점

- 반드시 `'StartNow'`로 로깅을 시작했거나 `'StartAtFlip'`으로 예약한 `Flip`을 이미 호출한 뒤에 실행해야 하며, 너무 일찍 호출하면 오류가 발생합니다.
- `buttonStates`는 `n×5` 행렬(각 열이 버튼 1~5의 `0`=놓임/`1`=눌림 상태)이며, 버튼 1회 누름·놓임은 전이 2행으로 기록되고 30 ms 디바운싱이 적용됩니다.
- `transitionTimesSecs`는 DataPixx 시계 기준이므로 호스트 `GetSecs` 시간으로 변환하려면 `PsychDataPixx` 변환 함수를 사용하며, `underflows > 0`이면 이벤트 손실이 발생한 것입니다.

---
<sub>출처: [psychtoolbox.org/docs/ResponsePixx](https://psychtoolbox.org/docs/ResponsePixx) · 확인: 2026-12-25 · 관련: [ResponsePixx](ResponsePixx.md), [ResponsePixx('StartNow')](ResponsePixx-StartNow.md), [ResponsePixx('StartAtFlip')](ResponsePixx-StartAtFlip.md), [PsychDataPixx](PsychDataPixx.md)</sub>
