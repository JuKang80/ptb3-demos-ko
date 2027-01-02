# ResponsePixx('GetButtons') — 버튼 상태 즉시 조회

ResponsePixx 반응 버튼 박스의 현재 버튼 상태(`buttonStates`)와 조회 시점의 DataPixx 박스 시간(`boxTimeSecs`) 및 호스트 `GetSecs` 시간(`getsecsTimeSecs`)을 즉시 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
[buttonStates, boxTimeSecs, getsecsTimeSecs] = ResponsePixx('GetButtons');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 현재 버튼 상태와 박스·호스트 타임스탬프 즉시 반환 | — |

## 주의할 점

- 버튼 상태의 정밀 전이 이력과 하드웨어 타임스탬프가 필요한 반응시간 실험에서는 `'StartNow'`/`'StartAtFlip'`과 `'GetLoggedResponses'` 조합을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/ResponsePixx](https://psychtoolbox.org/docs/ResponsePixx) · 확인: 2026-12-25 · 관련: [ResponsePixx](ResponsePixx.md), [ResponsePixx('GetLoggedResponses')](ResponsePixx-GetLoggedResponses.md), [ResponsePixx('Open')](ResponsePixx-Open.md)</sub>
