# Datapixx('DisablePropixxGcdShiftHardware') — PROPixx GCD 하드웨어 이동 제어 끄기

> 📘 원문 번역본: [Datapixx('DisablePropixxGcdShiftHardware') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisablePropixxGcdShiftHardware.md)

PROPixx 시선 조건부 디스플레이(GCD)의 하드웨어 입력 기반 이동 제어를 끄고, 소프트웨어 함수로 이동 값을 직접 제어할 수 있도록 전환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisablePropixxGcdShiftHardware');  % 소프트웨어 기반 GCD 이동 제어로 전환
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisablePropixxGcdShiftHardware'`만 전달 | — |

## 주의할 점

- 이 모드에서는 디지털·아날로그 하드웨어 입력 대신 소프트웨어 이동 설정 함수로 오프셋을 갱신해야 합니다.
- 하드웨어 브리지를 통한 자동 이동으로 전환하려면 `EnablePropixxGcdShiftHardware`를 사용하며, 자세한 흐름은 `PROPixxGCDDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisablePropixxGcdShiftHardware](https://psychtoolbox.org/docs/Datapixx-DisablePropixxGcdShiftHardware) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxGcdShiftHardware')](Datapixx-EnablePropixxGcdShiftHardware.md), [Datapixx('DisablePropixxGcdShift')](Datapixx-DisablePropixxGcdShift.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
