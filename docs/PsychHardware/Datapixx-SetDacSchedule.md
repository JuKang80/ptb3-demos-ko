# Datapixx('SetDacSchedule') — DAC 파형 재생 스케줄 설정

> 📘 원문 번역본: [Datapixx('SetDacSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetDacSchedule.md)

DAC 출력 채널로 아날로그 파형을 자율적으로 재생할 지연, 속도, 길이, 채널 목록과 버퍼 구성을 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('WriteDacBuffer', waveData, 0, [0 1]);         % RAM 버퍼에 파형 미리 저장
Datapixx('SetDacSchedule', 0, 1000, 100000, [0 1]);     % 1kHz, 10만 샘플 재생
Datapixx('StartDacSchedule');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `scheduleOnset` | 스케줄 시작부터 첫 파형 샘플이 DAC로 출력될 때까지의 지연(배정밀도 초) | 필수 |
| `scheduleRate` | 파형 갱신 속도(단일 숫자: 정수 샘플/초, 2원소 `[속도, 단위]`: 단위 `1`=정수 샘플/초, `2`=정수 샘플/비디오 프레임, `3`=배정밀도 초/샘플) | 필수 |
| `maxScheduleFrames` | 재생할 총 샘플 수(`0`이면 `StopDacSchedule`로 멈출 때까지 계속 재생) | 필수 |
| `channelList` | 갱신할 DAC 채널 목록(`0`~`GetDacNumChannels`-1 범위 정수 1개 이상) | `0` |
| `bufferBaseAddress` | 파형 데이터를 담을 Datapixx 내부 RAM 버퍼 시작 주소 | `0` |
| `numBufferFrames` | Datapixx 내부 RAM 파형 버퍼 크기 | `maxScheduleFrames` |

## 주의할 점

- 어떤 `scheduleRate` 형식을 선택해도 결과 갱신 속도는 1MHz를 넘을 수 없으며, `channelList`의 채널 수는 `WriteDacBuffer`로 내려받은 채널 수와 같아야 합니다.
- `maxScheduleFrames`가 `numBufferFrames`보다 크거나 `0`이면 원형 버퍼로 동작하므로, `GetDacStatus`의 `freeBufferFrames`를 확인하며 스트리밍 모드의 `WriteDacBuffer`로 데이터를 채웁니다(주기 파형 버퍼 갱신에도 활용 가능).
- `StartDacSchedule`를 호출할 때마다 반드시 그 앞에 `SetDacSchedule` 호출이 선행해야 합니다. 하드웨어 타이밍은 마이크로초 정밀도이며, 예시는 `DatapixxDac*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetDacSchedule](https://psychtoolbox.org/docs/Datapixx-SetDacSchedule) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('WriteDacBuffer')](Datapixx-WriteDacBuffer.md), [Datapixx('StartDacSchedule')](Datapixx-StartDacSchedule.md), [Datapixx('StopDacSchedule')](Datapixx-StopDacSchedule.md), [Datapixx('GetDacStatus')](Datapixx-GetDacStatus.md), [Datapixx('GetDacNumChannels')](Datapixx-GetDacNumChannels.md)</sub>
