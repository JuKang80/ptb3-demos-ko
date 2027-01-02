# ResponsePixx — VPixx ResponsePixx 반응 버튼 박스 제어

> 📘 원문 번역본: [ResponsePixx — 원문 충실 번역](../../docs-full-ko/PsychHardware/ResponsePixx.md)

VPixx DataPixx/ViewPixx 디지털 입력 포트를 통해 ResponsePixx 버튼 박스(기본 5버튼: 빨강·노랑·초록·파랑·흰색, 최대 16버튼)의 반응 로깅과 버튼 조명을 즉시 또는 `Flip`에 동기화해 제어하는 함수입니다.

## 자주 쓰는 예시

```matlab
ResponsePixx('Open');
ResponsePixx('StartAtFlip', [], 1, [1 1 1 1 1], 0.8);
Screen('Flip', window);
[buttonStates, transitionTimesSecs] = ResponsePixx('GetLoggedResponses', 1);
ResponsePixx('Close');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | `'Open'`, `'Close'`, `'StartNow'`, `'StopNow'`, `'StartAtFlip'`, `'StopAtFlip'`, `'GetLoggedResponses'`, `'GetButtons'` 중 하나 | 필수 |
| `varargin` | 선택한 하위 명령에 필요한 버퍼 크기, 버튼 수, Flip 번호, 조명 상태·밝기, 대기 개수 등 | 명령별 기본값 |

## 주의할 점

- `'StartNow'`/`'StopNow'`와 `'StartAtFlip'`/`'StopAtFlip'`을 한 실험에서 섞어 쓰면 예기치 않은 동기화 버그가 생길 수 있으므로 한 가지 방식만 일관되게 사용합니다.
- 휴대용 5버튼 모델의 인덱스 `[1, 2, 3, 4, 5]`는 `[빨강, 노랑, 초록, 파랑, 흰색]`에 대응하며, DataPixx 마지막 8개 핀은 버튼 조명 구동 전용입니다.
- DataPixx 시계 타임스탬프를 호스트 `GetSecs` 시간으로 정밀 변환하려면 `PsychDataPixx('GetPreciseTime')` 및 `PsychDataPixx('BoxsecsToGetsecs')`를 활용합니다.

---
<sub>출처: [psychtoolbox.org/docs/ResponsePixx](https://psychtoolbox.org/docs/ResponsePixx) · 확인: 2026-12-23 · 관련: [ResponsePixx('Open')](ResponsePixx-Open.md), [ResponsePixx('StartAtFlip')](ResponsePixx-StartAtFlip.md), [ResponsePixx('GetLoggedResponses')](ResponsePixx-GetLoggedResponses.md), [ResponsePixx('Close')](ResponsePixx-Close.md), [PsychDataPixx](PsychDataPixx.md)</sub>
