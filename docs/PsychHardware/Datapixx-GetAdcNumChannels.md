# Datapixx('GetAdcNumChannels') — ADC 입력 채널 수 조회

> 📘 원문 번역본: [Datapixx('GetAdcNumChannels') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetAdcNumChannels.md)

연결된 Datapixx 장치의 아날로그-디지털 변환(ADC) 입력 채널 수를 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
numAdcChans = Datapixx('GetAdcNumChannels');  % ADC 입력 채널 수 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `adcNumChannels` *(반환)* | 장치에 탑재된 ADC 입력 채널 수 | — |

## 주의할 점

- 표준 Datapixx는 16비트 해상도의 ADC 입력 채널 16개를 제공하며, 최대 200kHz 속도로 동시 샘플링할 수 있습니다.
- 실제 전압 조회나 연속 수집 설정 예제는 `DatapixxAdc*Demo` 파일들을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetAdcNumChannels](https://psychtoolbox.org/docs/Datapixx-GetAdcNumChannels) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('GetAdcVoltages')](Datapixx-GetAdcVoltages.md), [Datapixx('SetAdcSchedule')](Datapixx-SetAdcSchedule.md), [Datapixx('GetAdcRanges')](Datapixx-GetAdcRanges.md)</sub>
