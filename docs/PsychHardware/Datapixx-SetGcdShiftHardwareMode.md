# Datapixx('SetGcdShiftHardwareMode') — 하드웨어 브리지 모드 정하기

> 📘 원문 번역본: [Datapixx('SetGcdShiftHardwareMode') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetGcdShiftHardwareMode.md)

비디오 신호로 PROPixx에 정보를 전달할 때 사용하는 PROPixx 컨트롤러의 X/Y 입력 소스를 지정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetGcdShiftHardwareMode', 1);   % ADC0/1의 부호 있는 16비트 값을 X/Y로 사용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 입력 소스 모드(`0`=X/Y를 `0`으로 고정, `1`=ADC0/1 부호 있는 16비트, `2`=DIN11:00 및 DIN23:12 부호 있는 12비트) | 필수 |

## 주의할 점

- `mode`는 `0`, `1`, `2` 중 하나만 지정합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetGcdShiftHardwareMode](https://psychtoolbox.org/docs/Datapixx-SetGcdShiftHardwareMode) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableGcdShiftHardwareBridge')](Datapixx-EnableGcdShiftHardwareBridge.md), [Datapixx('EnablePropixxGcdShiftHardware')](Datapixx-EnablePropixxGcdShiftHardware.md)</sub>
