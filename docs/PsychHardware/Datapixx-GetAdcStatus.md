# Datapixx('GetAdcStatus') — ADC 수집 상태 조회

> 📘 원문 번역본: [Datapixx('GetAdcStatus') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetAdcStatus.md)

ADC 입력 모드, 수집 스케줄 진행 상태, 버퍼 프레임 위치 및 스트리밍 오류 횟수를 담은 구조체를 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');                      % 최신 장치 레지스터를 캐시로 갱신
adcStatus = Datapixx('GetAdcStatus');     % ADC 상태 구조체 조회
readyFrames = adcStatus.newBufferFrames;  % 새로 읽을 수 있는 프레임 수
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `status` *(반환)* | ADC 동작·스케줄·버퍼 정보를 담은 구조체 | — |
| `status.dacAdcLoopback` / `freeRunning` / `scheduleRunning` | 내부 DAC 루프백 여부(`1`/`0`), 연속 프리러닝 여부(`1`/`0`), 수집 스케줄 실행 중 여부(`1`/`0`) | — |
| `status.scheduleOnset` / `scheduleRate` / `scheduleRateUnits` | 시작 지연(초), 샘플링 속도, 단위(`1`=샘플/초, `2`=샘플/프레임, `3`=초/샘플) | — |
| `status.numChannels` / `chanSelString` / `chanRefString` | 스케줄 채널 수, 채널 선택 문자열(`-` 또는 채널 번호), 기준 문자열(`-`=싱글엔드, `D`=차동, `0`/`1`=REF0/1) | — |
| `status.bufferBaseAddress` / `bufferSize` / `numBufferFrames` | Datapixx RAM 버퍼 시작 주소, 크기(바이트), 전체 프레임 수 | — |
| `status.currentWriteFrame` / `currentReadFrame` / `newBufferFrames` / `maxScheduleFrames` | 다음 쓰기 프레임, 다음 읽기 프레임, 읽을 수 있는 프레임 수(`write - read`), 자동 정지 프레임(`0`=무제한) | — |
| `status.numStreamUnderflows` / `numStreamOverflows` | `SetAdcSchedule` 이후 `ReadAdcBuffer` 스트리밍 언더플로·오버플로 누적 횟수 | — |

## 주의할 점

- `Get*` 명령은 로컬 레지스터 캐시를 읽으므로 최신 하드웨어 상태를 확인하려면 직전에 `RegWrRd`를 호출합니다.
- 스트리밍 수집 시 `ReadAdcBuffer`에 요청하는 프레임 수는 `adcStatus.newBufferFrames`를 넘기지 않아야 언더플로를 피할 수 있습니다(예제: `DatapixxAdc*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetAdcStatus](https://psychtoolbox.org/docs/Datapixx-GetAdcStatus) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetAdcSchedule')](Datapixx-SetAdcSchedule.md), [Datapixx('StartAdcSchedule')](Datapixx-StartAdcSchedule.md), [Datapixx('StopAdcSchedule')](Datapixx-StopAdcSchedule.md), [Datapixx('ReadAdcBuffer')](Datapixx-ReadAdcBuffer.md)</sub>
