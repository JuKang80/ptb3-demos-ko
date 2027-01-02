# Datapixx('DisableVideoScanningBacklight') — 스캐닝 백라이트 끄기

> 📘 원문 번역본: [Datapixx('DisableVideoScanningBacklight') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableVideoScanningBacklight.md)

VIEWPixx의 LED 백라이트 스캐닝 모드를 끄고 백라이트가 연속으로 계속 켜져 있는 상태로 설정하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisableVideoScanningBacklight');  % LED 백라이트를 연속 점등 상태로 전환
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableVideoScanningBacklight'`만 전달 | — |

## 주의할 점

- LCD 픽셀 갱신에 맞춘 스캐닝 백라이트로 전환 아티팩트를 줄이려면 반대로 `EnableVideoScanningBacklight`을 사용합니다.
- 설정을 반영하려면 `RegWrRd`를 호출해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableVideoScanningBacklight](https://psychtoolbox.org/docs/Datapixx-DisableVideoScanningBacklight) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableVideoScanningBacklight')](Datapixx-EnableVideoScanningBacklight.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
