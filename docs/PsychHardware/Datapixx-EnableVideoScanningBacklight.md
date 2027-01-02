# Datapixx('EnableVideoScanningBacklight') — VIEWPixx 스캐닝 백라이트 켜기

> 📘 원문 번역본: [Datapixx('EnableVideoScanningBacklight') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableVideoScanningBacklight.md)

VIEWPixx의 LED 백라이트를 LCD 픽셀 갱신 주기에 맞춰 순차 스캔하도록 켜서 픽셀 상승·하강 시간으로 인한 시각 아티팩트를 줄이는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnableVideoScanningBacklight');  % LCD 동기 스캐닝 백라이트 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnableVideoScanningBacklight'`만 전달 | — |

## 주의할 점

- 스캐닝 백라이트 강도는 `SetVideoBacklightIntensity`로 조절하며, 해제하려면 `DisableVideoScanningBacklight`를 호출합니다.
- 호출 후 `RegWrRd`를 실행해야 VIEWPixx에 반영됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableVideoScanningBacklight](https://psychtoolbox.org/docs/Datapixx-EnableVideoScanningBacklight) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisableVideoScanningBacklight')](Datapixx-DisableVideoScanningBacklight.md), [Datapixx('SetVideoBacklightIntensity')](Datapixx-SetVideoBacklightIntensity.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
