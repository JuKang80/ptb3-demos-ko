# Datapixx('GetDacNumChannels') — DAC 출력 채널 수 조회

> 📘 원문 번역본: [Datapixx('GetDacNumChannels') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetDacNumChannels.md)

연결된 Datapixx 장치의 디지털-아날로그 변환(DAC) 출력 채널 수를 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
numDacChans = Datapixx('GetDacNumChannels');  % DAC 출력 채널 수 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `dacNumChannels` *(반환)* | 장치에 탑재된 DAC 출력 채널 수 | — |

## 주의할 점

- 표준 Datapixx에는 정밀 아날로그 파형 생성을 위해 최대 1MHz로 갱신할 수 있는 16비트 DAC 채널 4개가 탑재되어 있습니다.
- 아날로그 전압 출력 및 파형 재생 예제는 `DatapixxDac*Demo` 파일들을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetDacNumChannels](https://psychtoolbox.org/docs/Datapixx-GetDacNumChannels) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDacVoltages')](Datapixx-SetDacVoltages.md), [Datapixx('SetDacSchedule')](Datapixx-SetDacSchedule.md), [Datapixx('GetDacRanges')](Datapixx-GetDacRanges.md)</sub>
