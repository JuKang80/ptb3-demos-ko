# PsychDataPixx('SetVideoVerticalStereo') — DPixx 수직 스테레오 비디오 모드 전환

DataPixx 장치의 수직 스테레오(vertical stereo) 비디오 모드를 즉시 지정한 `mode`로 전환합니다.

## 자주 쓰는 예시

```matlab
PsychDataPixx('SetVideoVerticalStereo', 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | DPixx 수직 스테레오 비디오 모드 번호(가능한 값은 `Datapixx SetVideoVerticalStereo?`에서 확인) | 필수 |

## 주의할 점

- 보통 `PsychImaging()`으로 스테레오 창을 열 때 필요한 모드가 자동 설정되므로 직접 호출할 필요가 없습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('SetVideoMode')](PsychDataPixx-SetVideoMode.md), [PsychDataPixx('SetVideoHorizontalSplit')](PsychDataPixx-SetVideoHorizontalSplit.md), [Datapixx](Datapixx.md)</sub>
