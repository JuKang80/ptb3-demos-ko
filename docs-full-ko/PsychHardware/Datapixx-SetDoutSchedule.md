# Datapixx('SetDoutSchedule') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetDoutSchedule
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetDoutSchedule') — 디지털 출력 스케줄 설정](../../docs/PsychHardware/Datapixx-SetDoutSchedule.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetDoutSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, bufferBaseAddress=8e6] [, numBufferFrames=maxScheduleFrames]);
```

자율적인(autonomous) TTL 디지털 출력 파형 재생을 위한 스케줄을 구성합니다. 디지털 출력 스케줄은 "Digital OUT" DB-25 커넥터의 `DOUT0`–`DOUT15` 비트를 구동합니다. 디지털 출력 파형은 복잡한 트리거링(triggering) 시퀀스나 그 밖의 임의의 디지털 파형을 생성하는 데 사용할 수 있습니다.

- `scheduleOnset`: 스케줄 시작과 첫 번째 파형 샘플이 디지털 출력으로 전송되는 시점 사이에 원하는 지연 시간(배정밀도 초 단위, double precision seconds)입니다.
- `scheduleRate`: 연속되는 파형 샘플이 디지털 출력으로 전송되는 속도입니다. `scheduleRate`는 두 가지 형식을 가집니다. 단일 숫자이거나 2요소 배열일 수 있습니다. 단일 숫자이면 초당 정수 샘플 수(integer samples/second)를 지정합니다. 2요소 배열이면 첫 번째 요소가 속도를 지정하고, 두 번째 요소가 속도의 단위를 지정합니다.
  - `units = 1`이면 속도를 초당 정수 샘플 수(integer samples/second)로 해석합니다.
  - `units = 2`이면 속도를 비디오 프레임당 정수 샘플 수(integer samples/video frame)로 해석합니다.
  - `units = 3`이면 속도를 샘플당 배정밀도 초(double precision seconds/sample, 샘플 주기)로 해석합니다.
  실제로 어떤 형식을 선택하든 결과 갱신 속도는 10 MHz를 초과할 수 없습니다.
- `maxScheduleFrames`: 전체 파형의 길이가 고정되어 미리 알려져 있는지에 따라 두 가지 모드로 동작합니다. 파형 길이를 알고 있는 경우(예: 100000 샘플)에는 `maxScheduleFrames`에 그대로 `100000`을 전달하면 됩니다. 이 모드에서는 `StartDoutSchedule`로 디지털 파형 스케줄을 시작한 뒤 `maxScheduleFrames`에 도달하면 스케줄이 자동으로 종료됩니다. 파형 길이를 미리 알지 못하는 경우에는 `maxScheduleFrames`에 `0`을 전달합니다. 이 모드에서는 `StopDoutSchedule`을 사용하여 수동으로 중지할 때까지 파형 출력이 계속됩니다.
- `bufferBaseAddress`: Datapixx 내부에서 파형 데이터를 보관하는 RAM 버퍼의 시작 주소를 지정합니다. `StartDoutSchedule`을 호출하기 전에 `WriteDoutBuffer`를 사용하여 이 주소로 파형 데이터를 다운로드하십시오.
- `numBufferFrames`: Datapixx RAM에 있는 파형 버퍼의 크기를 지정합니다. 많은 응용 분야에서 Datapixx는 재생을 시작하기 전에 `WriteDoutBuffer`로 여러 개의 전체 파형을 다운로드할 수 있을 만큼 충분한 RAM을 갖추고 있습니다. 이러한 경우에는 `numBufferFrames`를 기본값인 `maxScheduleFrames` 그대로 둘 수 있습니다. `maxScheduleFrames`가 `numBufferFrames`보다 크거나 `0`인 경우, 파형 프레임 카운터가 `numBufferFrames`의 배수에 도달할 때마다 파형 버퍼 주소가 자동으로 `bufferBaseAddress`로 되돌아갑니다(wrap back). 이러한 순환 버퍼(circular buffer) 효과는 임의로 긴 파형을 디지털 출력 스케줄로 스트리밍하는 데 사용할 수 있습니다. `GetDoutStatus`가 반환하는 `freeBufferFrames`를 모니터링하고, 스트리밍 모드의 `WriteDoutBuffer`를 사용하여 이미 재생이 끝난 버퍼 공간에 새 파형 데이터를 이어 붙이면 됩니다. 또한 순환 버퍼 효과는 주기적인 파형을 매우 효율적으로 구현하는 데도 활용할 수 있습니다. 예를 들어, 하이(high) 1개와 로우(low) 1개, 단 2개의 샘플만 채운 버퍼로 주기적인 클록(clock) 출력을 생성할 수 있으며, 생성된 클록 출력은 연속적으로 실행됩니다.

`StartDoutSchedule`을 호출할 때마다 그에 앞서 반드시 `SetDoutSchedule`을 호출해야 합니다(즉, `StartDoutSchedule`을 여러 번 호출하는 경우 매번 각자 별도의 `SetDoutSchedule` 호출이 필요합니다).

스케줄 타이밍은 마이크로초(microsecond) 정밀도의 하드웨어로 구현됩니다.

예시는 `DatapixxDout*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`WriteDoutBuffer`, `StartDoutSchedule`, `StopDoutSchedule`, `GetDoutStatus`
