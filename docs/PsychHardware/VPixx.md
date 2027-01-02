# VPixx — DatapixxToolbox 대상 하드웨어 제조사

DataPixx, ViewPixx, ProPixx, ResponsePixx, TrackPixx 등 정밀 시각·청각·반응 하드웨어를 제작하는 제조사로, Psychtoolbox에서는 `DatapixxToolbox`와 `PsychDataPixx`를 통해 제어합니다.

## 자주 쓰는 예시

```matlab
PsychDataPixx('Open');
status = Datapixx('GetStatus');
PsychDataPixx('Close');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(제조사 항목)* | 별도 함수가 아니며 `Datapixx`, `PsychDataPixx`, `ResponsePixx`, `PsychProPixx` 함수군으로 제어 | — |

## 주의할 점

- VPixx 장치의 저수준 레지스터 제어는 `Datapixx`, 고수준 타이밍·시계 동기화는 `PsychDataPixx`, 반응 박스는 `ResponsePixx`, 고속 프로젝터는 `PsychProPixx` 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-26 · 관련: [Datapixx](Datapixx.md), [PsychDataPixx](PsychDataPixx.md), [ResponsePixx](ResponsePixx.md), [PsychProPixx](PsychProPixx.md)</sub>
