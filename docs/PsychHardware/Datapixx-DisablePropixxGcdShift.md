# Datapixx('DisablePropixxGcdShift') — PROPixx GCD 프레임 단위 이동 모드 끄기

> 📘 원문 번역본: [Datapixx('DisablePropixxGcdShift') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisablePropixxGcdShift.md)

PROPixx 시선 조건부 디스플레이(Gaze Contingent Display, GCD)의 프레임 단위 이미지 이동 모드를 꺼서 영상이 가로·세로로 이동하지 않게 하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisablePropixxGcdShift');  % PROPixx GCD 프레임 단위 이동 끄기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisablePropixxGcdShift'`만 전달 | — |

## 주의할 점

- GCD 실험이 끝난 뒤 일반 고정 영상 출력으로 되돌릴 때 호출하고 `RegWrRd`로 반영합니다.
- PROPixx GCD 전체 사용 흐름은 `PROPixxGCDDemo.m` 예제를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisablePropixxGcdShift](https://psychtoolbox.org/docs/Datapixx-DisablePropixxGcdShift) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxGcdShift')](Datapixx-EnablePropixxGcdShift.md), [Datapixx('DisablePropixxGcdShiftSubframe')](Datapixx-DisablePropixxGcdShiftSubframe.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
