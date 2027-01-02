# Datapixx('EnableAdcFreeRunning') — ADC 프리러닝 모드 켜기

> 📘 원문 번역본: [Datapixx('EnableAdcFreeRunning') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableAdcFreeRunning.md)

아날로그-디지털 변환기(ADC)가 시스템 최대 속도인 200kHz로 연속 변환하는 프리러닝(free-running) 모드를 켜는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnableAdcFreeRunning');   % 200kHz 연속 ADC 변환 켜기
Datapixx('RegWrRd');
voltages = Datapixx('GetAdcVoltages');  % 수동 폴링으로 현재 전압 읽기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnableAdcFreeRunning'`만 전달 | — |

## 주의할 점

- `GetAdcVoltages`를 수동으로 호출해 낮은 속도로 아날로그 입력을 모니터링할 때만 켜는 것이 권장됩니다.
- 고속 아날로그 수집 스케줄을 돌릴 때는 `DisableAdcFreeRunning`으로 꺼야 샘플링 개구(sampling aperture)의 5마이크로초 타이밍 불확실성을 없앨 수 있습니다(예제: `DatapixxAdc*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableAdcFreeRunning](https://psychtoolbox.org/docs/Datapixx-EnableAdcFreeRunning) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisableAdcFreeRunning')](Datapixx-DisableAdcFreeRunning.md), [Datapixx('GetAdcStatus')](Datapixx-GetAdcStatus.md), [Datapixx('GetAdcVoltages')](Datapixx-GetAdcVoltages.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
