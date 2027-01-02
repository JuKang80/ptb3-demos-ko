# Datapixx('SetDinLog') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetDinLog
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetDinLog') — 디지털 입력 전이 로깅 설정](../../docs/PsychHardware/Datapixx-SetDinLog.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetDinLog' [, bufferBaseAddress=12e6] [, numBufferFrames=1000]);
```

디지털 입력 전이(transition) 로깅을 구성합니다. 로그는 디지털 입력의 상승 에지(rising edge)와 하강 에지(falling edge)를 해당 타임태그(timetag)와 함께 보고하며, 버튼 박스 응답을 모니터링하거나 병렬 포트 데이터를 읽는 가장 좋은 방법입니다.

- `bufferBaseAddress`: Datapixx 내부에서 기록된 데이터를 보관할 RAM 버퍼의 시작 주소를 지정합니다. `StartDinLog`를 호출한 후 이 주소에서 기록된 데이터를 업로드하려면 `ReadDinLog`를 사용하십시오.
- `numBufferFrames`: Datapixx RAM 내 로그 버퍼의 원하는 크기를 지정합니다. 이 버퍼는 순환 버퍼(circular buffer)이므로 연속된 `ReadDinLog` 호출 사이에 기록되는 모든 전이를 보관할 수 있을 만큼 충분히 커야 합니다. `GetDinStatus`가 반환하는 `newLogFrames`는 마지막 `ReadDinLog` 호출 이후 기록된 전이 수를 나타냅니다.

첫 번째 `StartDinLog` 호출 앞에는 로그를 초기화하고 비우기 위해 반드시 `SetDinLog` 호출이 선행되어야 한다는 점에 유의하십시오. `SetDinLog`가 한 번 호출된 후에는 `StartDinLog`와 `StopDinLog`를 여러 번 호출하여 로깅을 활성화하고 비활성화할 수 있습니다.

기록되는 타임태그는 하드웨어에서 마이크로초 정밀도로 구현된다는 점에 유의하십시오.

예시는 `DatapixxSimonGame`, `DatapixxDin*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`EnableDinDebounce`, `StartDinLog`, `StopDinLog`, `GetDinStatus`, `ReadDinLog`
