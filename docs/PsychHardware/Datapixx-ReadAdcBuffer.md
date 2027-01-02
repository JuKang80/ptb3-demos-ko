# Datapixx('ReadAdcBuffer') — ADC 수집 버퍼 데이터 읽기

> 📘 원문 번역본: [Datapixx('ReadAdcBuffer') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-ReadAdcBuffer.md)

Datapixx 내부 수집 버퍼에 저장된 ADC 전압 데이터와 타임태그를 로컬 호스트로 올려받는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
adcStatus = Datapixx('GetAdcStatus');
[adcData, adcTimes, underflow, overflow] = Datapixx('ReadAdcBuffer', adcStatus.newBufferFrames, -1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `numFrames` | 읽어올 수집 프레임 수(스트리밍 시 `newBufferFrames` 이하) | 필수 |
| `bufferAddress` | Datapixx RAM 바이트 주소(`-1`이면 순환 버퍼 연속 스트리밍) | 마지막 `SetAdcSchedule`의 `bufferBaseAddress` |
| `bufferData` *(반환)* | 수집된 ADC 전압 행렬(행=채널, 열=샘플 프레임) | — |
| `bufferTimetags` *(반환)* | 각 프레임의 타임태그 행 벡터(전원 기준 배정밀도 초) | — |
| `underflow` / `overflow` *(반환)* | 스트리밍 읽기 과속(`underflow=1`) 또는 지연으로 데이터 손실(`overflow=1`) 플래그 | — |

## 주의할 점

- `ReadAdcBuffer`는 반환 채널 수가 마지막 `SetAdcSchedule`에 지정한 채널 수와 같다고 가정합니다.
- 스트리밍(`bufferAddress = -1`) 시 `numFrames`가 `GetAdcStatus`의 `newBufferFrames`를 넘으면 언더플로가, 읽기가 늦어 `newBufferFrames`가 `numBufferFrames`를 넘으면 오버플로(데이터 손실)가 발생하며 `numStreamUnderflows`·`numStreamOverflows` 카운터도 증가합니다.
- `numFrames`를 기존 `bufferData` 크기에 맞춰 호출하면 동적 메모리 할당 오버헤드를 줄일 수 있습니다(예제: `DatapixxAdc*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-ReadAdcBuffer](https://psychtoolbox.org/docs/Datapixx-ReadAdcBuffer) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetAdcSchedule')](Datapixx-SetAdcSchedule.md), [Datapixx('StartAdcSchedule')](Datapixx-StartAdcSchedule.md), [Datapixx('StopAdcSchedule')](Datapixx-StopAdcSchedule.md), [Datapixx('GetAdcStatus')](Datapixx-GetAdcStatus.md)</sub>
