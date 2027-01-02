# PsychDataPixx('SetVideoHorizontalSplit') — DPixx 비디오 분할 모드 즉시 전환

DataPixx 장치의 수평 비디오 분할(horizontal split) 모드를 즉시 지정한 `mode`로 전환합니다.

## 자주 쓰는 예시

```matlab
PsychDataPixx('SetVideoHorizontalSplit', 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | DPixx 비디오 분할 모드 번호(가능한 값은 `Datapixx SetVideoHorizontalSplit?`에서 확인) | 필수 |

## 주의할 점

- 보통 `PsychImaging()`으로 DataPixx 창을 구성할 때 필요한 비디오 모드가 자동 설정되므로 직접 호출할 일은 드뭅니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('SetVideoMode')](PsychDataPixx-SetVideoMode.md), [PsychDataPixx('SetVideoVerticalStereo')](PsychDataPixx-SetVideoVerticalStereo.md), [Datapixx](Datapixx.md)</sub>
