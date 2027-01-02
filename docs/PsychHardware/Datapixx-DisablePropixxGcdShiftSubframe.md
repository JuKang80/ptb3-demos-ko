# Datapixx('DisablePropixxGcdShiftSubframe') — PROPixx GCD 서브프레임 이동 끄기

> 📘 원문 번역본: [Datapixx('DisablePropixxGcdShiftSubframe') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisablePropixxGcdShiftSubframe.md)

프레임 제시 도중 PROPixx DLP 서브프레임 단위로 영상을 이동하는 시선 조건부 디스플레이(GCD) 서브프레임 이동 모드를 끄는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisablePropixxGcdShiftSubframe');  % DLP 서브프레임 단위 GCD 이동 끄기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisablePropixxGcdShiftSubframe'`만 전달 | — |

## 주의할 점

- 서브프레임 단위 GCD 이동을 켤 때는 `EnablePropixxGcdShiftSubframe`을 사용합니다.
- 설정 변경 후 `RegWrRd`를 호출해야 적용되며, 전체 구성 예제는 `PROPixxGCDDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisablePropixxGcdShiftSubframe](https://psychtoolbox.org/docs/Datapixx-DisablePropixxGcdShiftSubframe) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxGcdShiftSubframe')](Datapixx-EnablePropixxGcdShiftSubframe.md), [Datapixx('DisablePropixxGcdShift')](Datapixx-DisablePropixxGcdShift.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
