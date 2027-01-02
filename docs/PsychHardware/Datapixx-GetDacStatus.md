# Datapixx('GetDacStatus') — DAC 파형 재생 상태 조회

> 📘 원문 번역본: [Datapixx('GetDacStatus') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetDacStatus.md)

DAC 아날로그 파형 재생 스케줄, 선택 채널, 버퍼 프레임 위치 및 스트리밍 오류 횟수를 담은 구조체를 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
dacStatus = Datapixx('GetDacStatus');
isPlaying = dacStatus.scheduleRunning;  % 1=실행 중, 0=정지
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `status` *(반환)* | DAC 스케줄·버퍼 상태 구조체 | — |
| `status.scheduleRunning` / `scheduleOnset` / `scheduleRate` / `scheduleRateUnits` | 실행 중 여부(`1`/`0`), 시작 지연(초), 샘플링 속도, 단위(`1`=샘플/초, `2`=샘플/프레임, `3`=초/샘플) | — |
| `status.numChannels` / `channelString` | 스케줄·버퍼에 포함된 DAC 채널 수, 채널별 활성 상태 문자열(비활성 `-`, 활성 채널 번호) | — |
| `status.bufferBaseAddress` / `bufferSize` / `numBufferFrames` | 파형 버퍼 시작 주소, 크기(바이트), 전체 샘플 수 | — |
| `status.currentWriteFrame` / `currentReadFrame` / `freeBufferFrames` / `maxScheduleFrames` | 다음 쓰기 프레임, 현재 출력 프레임, 추가 쓰기 가능 프레임 수, 자동 정지 프레임(`0`=무제한) | — |
| `status.numStreamUnderflows` / `numStreamOverflows` | `SetDacSchedule` 이후 `WriteDacBuffer` 스트리밍 언더플로·오버플로 누적 횟수 | — |

## 주의할 점

- 로컬 레지스터 캐시에서 값을 읽으므로 호출 직전에 `RegWrRd`를 실행해야 최신 하드웨어 상태가 반영됩니다.
- 스트리밍 모드에서는 다음 `WriteDacBuffer` 쓰기 프레임 수가 `dacStatus.freeBufferFrames`를 넘지 않도록 유지합니다(예제: `DatapixxDac*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetDacStatus](https://psychtoolbox.org/docs/Datapixx-GetDacStatus) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDacSchedule')](Datapixx-SetDacSchedule.md), [Datapixx('StartDacSchedule')](Datapixx-StartDacSchedule.md), [Datapixx('StopDacSchedule')](Datapixx-StopDacSchedule.md), [Datapixx('WriteDacBuffer')](Datapixx-WriteDacBuffer.md)</sub>
