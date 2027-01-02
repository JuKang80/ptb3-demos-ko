# Datapixx('GetDacRanges') — DAC 채널별 출력 전압 범위 조회

> 📘 원문 번역본: [Datapixx('GetDacRanges') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetDacRanges.md)

모든 DAC 출력 채널이 지원하는 최소·최대 출력 전압 범위를 2차원 배열로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
dacRanges = Datapixx('GetDacRanges');  % 2 × nChans DAC 출력 전압 범위 행렬
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `dacRanges` *(반환)* | 모든 DAC 채널의 최소·최대 출력 전압을 담은 `2 × nChans` 행렬 | — |

## 주의할 점

- 반환 행렬의 열 수는 `GetDacNumChannels`가 반환하는 DAC 채널 수와 일치합니다.
- 전압 설정 및 파형 출력 예제는 `DatapixxDac*Demo` 파일들을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetDacRanges](https://psychtoolbox.org/docs/Datapixx-GetDacRanges) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('GetDacNumChannels')](Datapixx-GetDacNumChannels.md), [Datapixx('SetDacVoltages')](Datapixx-SetDacVoltages.md), [Datapixx('SetDacSchedule')](Datapixx-SetDacSchedule.md)</sub>
