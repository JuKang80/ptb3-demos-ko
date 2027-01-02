# Datapixx('GetDinStatus') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetDinStatus
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetDinStatus') — 디지털 입력 상태 조회](../../docs/PsychHardware/Datapixx-GetDinStatus.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
status = Datapixx('GetDinStatus');
```

다음과 같은 디지털 입력 상태 정보를 담은 구조체(`struct`)를 반환합니다.

- `doutDinLoopback`: 디지털 입력이 내부적으로 디지털 출력에 의해 구동되고 있으면 `1`, DB-25 커넥터의 실제 입력을 보고하고 있으면 `0`입니다.
- `dataDirection`: 24개 비트 중 어느 비트가 출력을 구동하고 있는지 보여 주는 마스크(mask)입니다.
- `dataOutStrength`: `SetDinDataDirection`으로 출력이 활성화된 포트들의 구동 강도(drive strength)입니다.
- `debounce`: 디지털 입력에 30밀리초 디바운스(debounce)가 적용되어 있으면 `1`입니다.
- `logRunning`: 전환 로깅(transition logging)이 현재 활성 상태이면 `1`, 정지 상태이면 `0`입니다.
- `bufferBaseAddress`: Datapixx 내부의 수집 데이터 버퍼 시작 주소(base address)입니다.
- `bufferSize`: 수집 데이터 버퍼의 바이트 수입니다.
- `numBufferFrames`: 수집 데이터 버퍼에 들어가는 총 샘플 수입니다.
- `currentWriteFrame`: 다음에 수집될 샘플이 기록될 버퍼 프레임입니다.
- `currentReadFrame`: 다음 `ReadDinLog` 호출에서 읽게 될 버퍼 프레임입니다.
- `newLogFrames`: `currentWriteFrame - currentReadFrame`입니다. 언더플로(underflow)를 일으키지 않고 다음 `ReadDinLog` 호출로 읽을 수 있는 최대 프레임 수입니다.
- `numLogUnderflows`: `SetDinLog` 이후 발생한 `ReadDinLog` 언더플로 횟수입니다. 자세한 내용은 `ReadDinLog`를 참고하십시오.

예시는 `DatapixxSimonGame` 및 `DatapixxDin*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`SetDinLog`, `StartDinLog`, `StopDinLog`, `ReadDinLog`
