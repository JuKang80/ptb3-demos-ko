# Datapixx('SetGcdShiftHardwareTransform') — 하드웨어 입력과 픽셀 이동 변환 정하기

> 📘 원문 번역본: [Datapixx('SetGcdShiftHardwareTransform') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetGcdShiftHardwareTransform.md)

시선 조건부 디스플레이에서 PROPixx 컨트롤러가 하드웨어 입력을 X/Y 픽셀 이동량으로 바꿀 때 적용하는 게인과 오프셋을 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetGcdShiftHardwareTransform', 512, 10, 512, 0);   % +10V에서 X=2058px, Y=2048px 이동
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `xGain` | X축 게인(풀스케일 입력 시 이동 픽셀 수를 4로 나눈 값, 부호 있는 16비트) | 필수 |
| `xOffset` | X축 오프셋(픽셀 단위, 부호 있는 16비트) | 필수 |
| `yGain` | Y축 게인(풀스케일 입력 시 이동 픽셀 수를 4로 나눈 값, 부호 있는 16비트) | 필수 |
| `yOffset` | Y축 오프셋(픽셀 단위, 부호 있는 16비트) | 필수 |

## 주의할 점

- 게인 기본값 `512`는 ADC 풀스케일 입력(`+10V`)에서 이미지를 오른쪽으로 `2048`픽셀 이동시킵니다. 오프셋 `10`을 더하면 `2058`픽셀 이동합니다.
- 게인과 오프셋 모두 부호 있는 16비트 정수로 구현됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetGcdShiftHardwareTransform](https://psychtoolbox.org/docs/Datapixx-SetGcdShiftHardwareTransform) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxGcdShift')](Datapixx-EnablePropixxGcdShift.md), [Datapixx('EnablePropixxGcdShiftHardware')](Datapixx-EnablePropixxGcdShiftHardware.md), [Datapixx('EnableGcdShiftHardwareBridge')](Datapixx-EnableGcdShiftHardwareBridge.md), [Datapixx('SetGcdShiftHardwareMode')](Datapixx-SetGcdShiftHardwareMode.md)</sub>
