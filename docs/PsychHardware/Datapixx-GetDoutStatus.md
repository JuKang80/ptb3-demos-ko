# Datapixx('GetDoutStatus') — 디지털 출력 상태 조회

> 📘 원문 번역본: [Datapixx('GetDoutStatus') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetDoutStatus.md)

디지털 출력(DOUT)의 버튼 스케줄·백라이트 펄스 설정과 파형 재생 스케줄 및 버퍼 상태를 담은 구조체를 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
doutStatus = Datapixx('GetDoutStatus');
freeFrames = doutStatus.freeBufferFrames;  % 추가 쓰기 가능한 버퍼 프레임 수
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `status` *(반환)* | 디지털 출력 설정 및 스케줄·버퍼 상태 구조체 | — |
| `status.buttonSchedules` / `backlightPulse` | DIN 버튼 트리거 자동 DOUT 스케줄 여부(`1`/`0`), DOUT15 백라이트 LED 게이팅 여부(`1`/`0`) | — |
| `status.scheduleRunning` / `scheduleOnset` / `scheduleRate` / `scheduleRateUnits` | 스케줄 실행 중 여부(`1`/`0`), 시작 지연(초), 샘플링 속도, 단위(`1`=샘플/초, `2`=샘플/프레임, `3`=초/샘플) | — |
| `status.bufferBaseAddress` / `bufferSize` / `numBufferFrames` | 파형 버퍼 시작 주소, 크기(바이트), 전체 샘플 수 | — |
| `status.currentWriteFrame` / `currentReadFrame` / `freeBufferFrames` / `maxScheduleFrames` | 다음 쓰기 프레임, 현재 출력 프레임, 쓰기 가능 프레임 수, 자동 정지 프레임(`0`=무제한) | — |
| `status.numStreamUnderflows` / `numStreamOverflows` | `SetDoutSchedule` 이후 `WriteDoutBuffer` 스트리밍 언더플로·오버플로 누적 횟수 | — |

## 주의할 점

- 최신 진행 상태를 확인하려면 직전에 `RegWrRd`를 실행해 로컬 레지스터 캐시를 업데이트합니다.
- 스트리밍 출력 시 `WriteDoutBuffer` 호출은 `doutStatus.freeBufferFrames` 이하의 프레임만 기록해야 오버플로를 막을 수 있습니다(예제: `DatapixxDout*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetDoutStatus](https://psychtoolbox.org/docs/Datapixx-GetDoutStatus) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDoutSchedule')](Datapixx-SetDoutSchedule.md), [Datapixx('StartDoutSchedule')](Datapixx-StartDoutSchedule.md), [Datapixx('StopDoutSchedule')](Datapixx-StopDoutSchedule.md), [Datapixx('WriteDoutBuffer')](Datapixx-WriteDoutBuffer.md)</sub>
