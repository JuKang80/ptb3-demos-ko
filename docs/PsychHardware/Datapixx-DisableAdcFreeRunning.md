# Datapixx('DisableAdcFreeRunning') — ADC 프리러닝 모드 끄기

> 📘 원문 번역본: [Datapixx('DisableAdcFreeRunning') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableAdcFreeRunning.md)

아날로그-디지털 변환기(ADC)의 200kHz 연속 프리러닝(free-running) 변환을 끄고, ADC 스케줄이 요청하는 정확한 시점에만 변환을 시작하도록 설정하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisableAdcFreeRunning');  % 고속 ADC 스케줄 전 프리러닝 끄기
Datapixx('RegWrRd');                % 레지스터 변경을 하드웨어에 반영
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableAdcFreeRunning'`만 전달 | — |

## 주의할 점

- 고속 아날로그 수집 스케줄을 실행할 때는 프리러닝 모드를 꺼야 샘플링 개구(sampling aperture)의 5마이크로초 타이밍 불확실성이 사라집니다.
- 반대로 `GetAdcVoltages`를 수동 호출해 저속 모니터링할 때만 `EnableAdcFreeRunning`을 켭니다(예제: `DatapixxAdc*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableAdcFreeRunning](https://psychtoolbox.org/docs/Datapixx-DisableAdcFreeRunning) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableAdcFreeRunning')](Datapixx-EnableAdcFreeRunning.md), [Datapixx('GetAdcStatus')](Datapixx-GetAdcStatus.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
