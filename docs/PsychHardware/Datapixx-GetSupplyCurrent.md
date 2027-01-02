# Datapixx('GetSupplyCurrent') — +5V 외부 어댑터 공급 전류 조회

> 📘 원문 번역본: [Datapixx('GetSupplyCurrent') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetSupplyCurrent.md)

외부 +5V AC 어댑터에서 Datapixx로 공급되는 전류를 암페어(A) 단위로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
supplyCurrentA = Datapixx('GetSupplyCurrent');  % 공급 전류(A) 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `supplyCurrent` *(반환)* | 외부 +5V AC 어댑터 공급 전류(A) | — |

## 주의할 점

- 공급 전류는 어댑터 정격(보통 `4A`)을 초과하지 않아야 합니다.
- 최신 센서 값을 읽으려면 직전에 `RegWrRd`를 호출하며, 전원 이상 점검 시 `GetSupplyVoltage`·`Is5VFault`와 함께 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetSupplyCurrent](https://psychtoolbox.org/docs/Datapixx-GetSupplyCurrent) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('GetSupplyVoltage')](Datapixx-GetSupplyVoltage.md), [Datapixx('Is5VFault')](Datapixx-Is5VFault.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
