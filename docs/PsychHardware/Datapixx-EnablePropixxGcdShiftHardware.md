# Datapixx('EnablePropixxGcdShiftHardware') — PROPixx GCD 하드웨어 이동 제어 켜기

> 📘 원문 번역본: [Datapixx('EnablePropixxGcdShiftHardware') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnablePropixxGcdShiftHardware.md)

PROPixx 시선 조건부 디스플레이(GCD)의 화면 이동 값을 호스트가 아닌 디지털·아날로그 하드웨어 입력으로 직접 제어하도록 켜는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnableGcdShiftHardwareBridge');    % 하드웨어 입력 브리지 켜기
Datapixx('EnablePropixxGcdShiftHardware');   % GCD 하드웨어 이동 제어 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnablePropixxGcdShiftHardware'`만 전달 | — |

## 주의할 점

- 이 모드에서는 이동 좌표가 디지털 입력(DIN) 또는 아날로그 입력(ADC)에서 전달되어야 합니다.
- PROPixx가 입력 데이터를 수신할 수 있도록 `EnableGcdShiftHardwareBridge` 등 하드웨어 브리지 기능을 함께 켜고 `RegWrRd`로 적용합니다(예제: `PROPixxGCDDemo.m`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnablePropixxGcdShiftHardware](https://psychtoolbox.org/docs/Datapixx-EnablePropixxGcdShiftHardware) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisablePropixxGcdShiftHardware')](Datapixx-DisablePropixxGcdShiftHardware.md), [Datapixx('EnableGcdShiftHardwareBridge')](Datapixx-EnableGcdShiftHardwareBridge.md), [Datapixx('SetGcdShiftHardwareMode')](Datapixx-SetGcdShiftHardwareMode.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
