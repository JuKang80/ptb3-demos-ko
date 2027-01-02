# Datapixx('EnablePropixxGcdShift') — PROPixx GCD 프레임 이동 모드 켜기

> 📘 원문 번역본: [Datapixx('EnablePropixxGcdShift') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnablePropixxGcdShift.md)

PROPixx 시선 조건부 디스플레이(Gaze Contingent Display, GCD)의 프레임 단위 이동 모드를 켜서 투사 이미지를 가로·세로로 이동할 수 있게 하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnablePropixxGcdShift');  % PROPixx 프레임 단위 GCD 이동 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnablePropixxGcdShift'`만 전달 | — |

## 주의할 점

- DLP 서브프레임 단위로 더 세밀하게 이동하려면 `EnablePropixxGcdShiftSubframe`을 사용합니다.
- 호출 후 `RegWrRd`를 실행해야 PROPixx에 반영되며, 전체 사용 흐름은 `PROPixxGCDDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnablePropixxGcdShift](https://psychtoolbox.org/docs/Datapixx-EnablePropixxGcdShift) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisablePropixxGcdShift')](Datapixx-DisablePropixxGcdShift.md), [Datapixx('EnablePropixxGcdShiftSubframe')](Datapixx-EnablePropixxGcdShiftSubframe.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
