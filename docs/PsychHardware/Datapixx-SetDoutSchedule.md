# Datapixx('SetDoutSchedule') — 디지털 출력 스케줄 설정

> 📘 원문 번역본: [Datapixx('SetDoutSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetDoutSchedule.md)

"Digital OUT" db-25 커넥터의 DOUT0~DOUT15 비트로 TTL 디지털 출력 파형을 자율 재생할 스케줄을 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('WriteDoutBuffer', waveData, 8e6);     % RAM 버퍼에 디지털 파형 미리 저장
Datapixx('SetDoutSchedule', 0, 1000, 100000);   % 1kHz, 10만 샘플 출력 스케줄 설정
Datapixx('StartDoutSchedule');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `scheduleOnset` | 스케줄 시작부터 첫 디지털 출력 샘플까지의 지연(배정밀도 초) | 필수 |
| `scheduleRate` | 샘플 출력 속도(단일 숫자: 정수 샘플/초, 2원소 `[속도, 단위]`: 단위 `1`=정수 샘플/초, `2`=정수 샘플/비디오 프레임, `3`=배정밀도 초/샘플) | 필수 |
| `maxScheduleFrames` | 출력할 총 샘플 수(`0`이면 `StopDoutSchedule`로 멈출 때까지 계속 출력) | 필수 |
| `bufferBaseAddress` | 파형 데이터를 담을 Datapixx 내부 RAM 버퍼 시작 주소 | `8e6` |
| `numBufferFrames` | Datapixx 내부 RAM 파형 버퍼 크기 | `maxScheduleFrames` |

## 주의할 점

- 어떤 `scheduleRate` 형식을 선택해도 결과 갱신 속도는 10MHz를 넘을 수 없습니다.
- `maxScheduleFrames`가 `numBufferFrames`보다 크거나 `0`이면 원형 버퍼로 동작하므로, `GetDoutStatus`의 `freeBufferFrames`를 확인하며 스트리밍 모드의 `WriteDoutBuffer`로 데이터를 채웁니다(높음/낮음 2샘플 버퍼로 연속 클록 출력 구현 가능).
- `StartDoutSchedule`를 호출할 때마다 반드시 그 앞에 `SetDoutSchedule` 호출이 선행해야 합니다. 하드웨어 타이밍은 마이크로초 정밀도이며, 예시는 `DatapixxDout*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetDoutSchedule](https://psychtoolbox.org/docs/Datapixx-SetDoutSchedule) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('WriteDoutBuffer')](Datapixx-WriteDoutBuffer.md), [Datapixx('StartDoutSchedule')](Datapixx-StartDoutSchedule.md), [Datapixx('StopDoutSchedule')](Datapixx-StopDoutSchedule.md), [Datapixx('GetDoutStatus')](Datapixx-GetDoutStatus.md)</sub>
