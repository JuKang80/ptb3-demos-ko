# Datapixx('Is5VFault') — +5V 출력 과전류 여부 조회

> 📘 원문 번역본: [Datapixx('Is5VFault') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-Is5VFault.md)

VESA 및 아날로그 I/O 포트의 +5V 전원 핀에서 500mA를 초과하는 과전류 상태가 발생했는지 확인하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
hasFault = Datapixx('Is5VFault');  % 과전류(500mA 초과) 시 0이 아닌 값
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `is5VFault` *(반환)* | +5V 출력 핀 과전류 발생 시 `0`이 아닌 값, 정상 시 `0` | — |

## 주의할 점

- Datapixx는 단락(short circuit)으로부터 회로를 보호하기 위해 VESA 및 Analog I/O의 +5V 출력을 내부적으로 `500mA`로 제한합니다.
- 최신 상태를 읽으려면 직전에 `RegWrRd`를 호출하고, 전체 공급 전류는 `GetSupplyCurrent`로 함께 점검합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-Is5VFault](https://psychtoolbox.org/docs/Datapixx-Is5VFault) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('GetSupplyCurrent')](Datapixx-GetSupplyCurrent.md), [Datapixx('GetSupplyVoltage')](Datapixx-GetSupplyVoltage.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
