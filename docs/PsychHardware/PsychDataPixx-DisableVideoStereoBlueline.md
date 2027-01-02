# PsychDataPixx('DisableVideoStereoBlueline') — 블루라인 스테레오 동기 라인 감지 끄기

DataPixx 장치의 블루라인 스테레오 동기 라인(blue-line stereo sync lines) 감지와 처리를 비활성화합니다.

## 자주 쓰는 예시

```matlab
PsychDataPixx('DisableVideoStereoBlueline');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 추가 인자 없이 블루라인 스테레오 동기 라인 감지를 끔 | — |

## 주의할 점

- `PsychImaging()` 호출 과정에서 DataPixx 스테레오 설정이 자동으로 처리되므로 보통 사용자 스크립트에서 직접 호출하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('EnableVideoStereoBlueline')](PsychDataPixx-EnableVideoStereoBlueline.md)</sub>
