# Datapixx('GetAdcRanges') — ADC 채널별 입력 전압 범위 조회

> 📘 원문 번역본: [Datapixx('GetAdcRanges') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetAdcRanges.md)

모든 ADC 입력 채널이 지원하는 최소·최대 입력 전압 범위를 2차원 배열로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
adcRanges = Datapixx('GetAdcRanges');  % 2 × nChans 전압 범위 행렬
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `adcRanges` *(반환)* | 모든 ADC 채널의 최소·최대 입력 전압을 담은 `2 × nChans` 행렬 | — |

## 주의할 점

- 반환 행렬의 열 수는 `GetAdcNumChannels`가 반환하는 ADC 채널 수와 같습니다.
- 채널별 전압 읽기나 스케줄 수집 예제는 `DatapixxAdc*Demo` 파일들을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetAdcRanges](https://psychtoolbox.org/docs/Datapixx-GetAdcRanges) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('GetAdcNumChannels')](Datapixx-GetAdcNumChannels.md), [Datapixx('GetAdcVoltages')](Datapixx-GetAdcVoltages.md), [Datapixx('SetAdcSchedule')](Datapixx-SetAdcSchedule.md)</sub>
