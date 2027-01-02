# Datapixx('SetAdcSchedule') — ADC 수집 스케줄 설정

> 📘 원문 번역본: [Datapixx('SetAdcSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetAdcSchedule.md)

ADC가 아날로그 신호를 자율적으로 수집할 지연, 속도, 길이, 채널 목록과 버퍼 구성을 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetAdcSchedule', 0, 1000, 100000, 0);          % 채널 0, 1kHz, 10만 샘플 수집
Datapixx('SetAdcSchedule', 0, [1000, 1], 0, [0 2; 0 2]); % 무한 수집(REF0 차동)
Datapixx('StartAdcSchedule');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `scheduleOnset` | 스케줄 시작부터 첫 ADC 샘플 수집까지의 지연(배정밀도 초) | 필수 |
| `scheduleRate` | 샘플 수집 속도(단일 숫자: 정수 샘플/초, 2원소 `[속도, 단위]`: 단위 `1`=정수 샘플/초, `2`=정수 샘플/비디오 프레임, `3`=배정밀도 초/샘플) | 필수 |
| `maxScheduleFrames` | 수집할 총 샘플 수(`0`이면 `StopAdcSchedule`로 멈출 때까지 계속 수집) | 필수 |
| `channelList` | 수집 채널과 차동 기준 2차원 행렬(1행: `0`~`GetAdcNumChannels`-1, 2행: `0`=싱글엔드, `1`=인접 채널 차동, `2`=REF0 기준, `3`=REF1 기준; 1행만 주면 싱글엔드) | `0` |
| `bufferBaseAddress` | 수집 데이터를 담을 Datapixx 내부 RAM 버퍼 시작 주소 | `4e6` |
| `numBufferFrames` | Datapixx 내부 RAM 수집 버퍼 크기 | `maxScheduleFrames` |

## 주의할 점

- 어떤 `scheduleRate` 형식을 쓰더라도 샘플링 속도는 200kHz를 넘을 수 없습니다.
- `maxScheduleFrames`가 `numBufferFrames`보다 크거나 `0`이면 원형 버퍼로 동작하므로, `GetAdcStatus`의 `newBufferFrames`를 확인하며 스트리밍 모드의 `ReadAdcBuffer`로 데이터를 읽어옵니다.
- `StartAdcSchedule`를 호출할 때마다 반드시 그 앞에 `SetAdcSchedule` 호출이 선행해야 합니다. 하드웨어 타이밍은 마이크로초 정밀도이며, 예시는 `DatapixxAdc*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetAdcSchedule](https://psychtoolbox.org/docs/Datapixx-SetAdcSchedule) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('StartAdcSchedule')](Datapixx-StartAdcSchedule.md), [Datapixx('StopAdcSchedule')](Datapixx-StopAdcSchedule.md), [Datapixx('GetAdcStatus')](Datapixx-GetAdcStatus.md), [Datapixx('ReadAdcBuffer')](Datapixx-ReadAdcBuffer.md), [Datapixx('GetRamSize')](Datapixx-GetRamSize.md), [Datapixx('GetAdcNumChannels')](Datapixx-GetAdcNumChannels.md)</sub>
