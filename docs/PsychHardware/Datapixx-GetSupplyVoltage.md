# Datapixx('GetSupplyVoltage') — +5V 외부 어댑터 공급 전압 조회

> 📘 원문 번역본: [Datapixx('GetSupplyVoltage') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetSupplyVoltage.md)

외부 +5V AC 어댑터에서 Datapixx로 공급되는 전압을 볼트(V) 단위로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
supplyVoltageV = Datapixx('GetSupplyVoltage');  % 공급 전압(V) 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `supplyVoltage` *(반환)* | 외부 +5V AC 어댑터 공급 전압(V) | — |

## 주의할 점

- Datapixx가 정상 동작하는 공칭 전압 범위는 `4.75~5.25V`입니다.
- 최신 측정값을 읽으려면 직전에 `RegWrRd`를 호출하며, 전류·과전류 이상은 `GetSupplyCurrent`·`Is5VFault`로 함께 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetSupplyVoltage](https://psychtoolbox.org/docs/Datapixx-GetSupplyVoltage) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('GetSupplyCurrent')](Datapixx-GetSupplyCurrent.md), [Datapixx('Is5VFault')](Datapixx-Is5VFault.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
