# Datapixx('EnablePropixxGcdShiftSubframe') — PROPixx GCD 서브프레임 이동 켜기

> 📘 원문 번역본: [Datapixx('EnablePropixxGcdShiftSubframe') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnablePropixxGcdShiftSubframe.md)

프레임이 제시되는 동안 PROPixx DLP 서브프레임마다 투사 이미지를 가로·세로로 이동하는 시선 조건부(GCD) 모드를 켜는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnablePropixxGcdShiftSubframe');  % DLP 서브프레임 단위 GCD 이동 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnablePropixxGcdShiftSubframe'`만 전달 | — |

## 주의할 점

- 프레임 단위 이동(`EnablePropixxGcdShift`)보다 지연이 적은 서브프레임 갱신이 필요할 때 사용합니다.
- 설정 후 `RegWrRd`를 호출해야 적용되며, 사용 예제는 `PROPixxGCDDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnablePropixxGcdShiftSubframe](https://psychtoolbox.org/docs/Datapixx-EnablePropixxGcdShiftSubframe) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisablePropixxGcdShiftSubframe')](Datapixx-DisablePropixxGcdShiftSubframe.md), [Datapixx('EnablePropixxGcdShift')](Datapixx-EnablePropixxGcdShift.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
