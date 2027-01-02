# PsychDataPixx('Close') — DataPixx 장치 연결 닫기

열려 있는 `PsychDataPixx` 가상 연결을 닫고, 마지막 연결이면 실제 물리 장치 연결을 해제하고 드라이버를 초기화합니다.

## 자주 쓰는 예시

```matlab
PsychDataPixx('Open');
% 실험 자극 제시 및 입출력 수행
PsychDataPixx('Close');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 추가 인자 없이 현재 가상 연결 카운트를 감소시키고 필요 시 장치를 닫음 | — |

## 주의할 점

- `PsychImaging`으로 DataPixx 그래픽 모드를 연 경우에는 해당 온스크린 창을 닫을 때 연결이 자동으로 닫힙니다. 직접 `PsychDataPixx('Open')`을 호출한 횟수에 맞춰 `'Close'`를 호출합니다.
- `'Close'`를 호출한 뒤에는 이후의 모든 `PsychDataPixx` 명령이 무효가 되므로 스크립트 맨 마지막에 실행합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('Open')](PsychDataPixx-Open.md), [PsychDataPixx(3)](PsychDataPixx-Callback3.md)</sub>
