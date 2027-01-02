# Datapixx('GetAdcVoltages') — ADC 최근 샘플 전압 조회

> 📘 원문 번역본: [Datapixx('GetAdcVoltages') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetAdcVoltages.md)

모든 ADC 입력 채널과 차동 기준 입력 채널에서 가장 최근에 샘플링된 전압을 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');  % 최신 레지스터 스냅샷 읽기
[adcDataVoltages, adcRefVoltages] = Datapixx('GetAdcVoltages');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `adcDataVoltages` *(반환)* | 모든 ADC 아날로그 데이터 입력 채널의 최근 샘플 전압 목록 | — |
| `adcRefVoltages` *(반환)* | 차동 수집(differential acquisition)용 추가 기준 입력 전압 목록 | — |

## 주의할 점

- 마지막 ADC 샘플이 갱신된 시점은 `EnableAdcFreeRunning` 설정(연속 샘플링 vs 스케줄 틱 샘플링)에 따라 달라집니다.
- 로컬 레지스터 캐시를 읽으므로 측정 직전에 `RegWrRd`를 호출해야 최신 전압을 얻을 수 있습니다(예제: `DatapixxAdc*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetAdcVoltages](https://psychtoolbox.org/docs/Datapixx-GetAdcVoltages) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableAdcFreeRunning')](Datapixx-EnableAdcFreeRunning.md), [Datapixx('EnableDacAdcLoopback')](Datapixx-EnableDacAdcLoopback.md), [Datapixx('SetAdcSchedule')](Datapixx-SetAdcSchedule.md)</sub>
