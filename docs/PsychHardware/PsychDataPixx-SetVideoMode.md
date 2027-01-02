# PsychDataPixx('SetVideoMode') — DPixx 비디오 처리 모드 즉시 전환

DataPixx 장치의 비디오 처리 모드를 즉시 지정한 `mode`로 전환합니다.

## 자주 쓰는 예시

```matlab
PsychDataPixx('SetVideoMode', 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | DPixx 비디오 처리 모드 번호(가능한 값은 `Datapixx SetVideoMode?`에서 확인) | 필수 |

## 주의할 점

- 일반적으로 `PsychImaging()` 설정 과정에서 적절한 비디오 모드가 자동 적용되므로(`help PsychImaging` 참고), 특수한 경우가 아니면 직접 호출하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('SetVideoHorizontalSplit')](PsychDataPixx-SetVideoHorizontalSplit.md), [PsychDataPixx('SetVideoVerticalStereo')](PsychDataPixx-SetVideoVerticalStereo.md), [PsychImaging](../PsychImaging.md)</sub>
