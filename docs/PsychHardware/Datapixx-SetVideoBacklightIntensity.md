# Datapixx('SetVideoBacklightIntensity') — 백라이트 강도 설정

> 📘 원문 번역본: [Datapixx('SetVideoBacklightIntensity') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetVideoBacklightIntensity.md)

VIEWPixx 디스플레이의 LED 백라이트 강도를 `0`에서 `1` 사이 값으로 조절합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetVideoBacklightIntensity', 0.5);   % LED 백라이트 강도 50%
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `intensity` | VIEWPixx LED 백라이트 강도(`0`~`1` 범위) | 필수 |

## 주의할 점

- 설정을 하드웨어에 반영하려면 `RegWr` 또는 `RegWrRd`를 호출합니다.
- 스캐닝 백라이트 제어와 함께 사용할 때는 `EnableVideoScanningBacklight`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetVideoBacklightIntensity](https://psychtoolbox.org/docs/Datapixx-SetVideoBacklightIntensity) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableVideoScanningBacklight')](Datapixx-EnableVideoScanningBacklight.md)</sub>
