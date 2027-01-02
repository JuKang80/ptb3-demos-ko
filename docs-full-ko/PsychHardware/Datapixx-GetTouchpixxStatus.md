# Datapixx('GetTouchpixxStatus') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetTouchpixxStatus
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetTouchpixxStatus') — TOUCHPixx 터치 패널 상태 조회](../../docs/PsychHardware/Datapixx-GetTouchpixxStatus.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
status = Datapixx('GetTouchpixxStatus');
```

다음과 같은 `TOUCHPixx` 터치 패널 상태 정보를 담은 구조체(`struct`)를 반환합니다.

- `enabled`: `TOUCHPixx` 터치 패널 하드웨어가 연결되어 있고 활성화되어 있으면 `1`입니다.
- `touchPanelMode`: 저항막 방식(Resistive) 터치 패널이면 `0`, 정전용량 방식(Capacitive) 터치 패널이면 `1`입니다.
- `stabilizeDuration`: `GetTouchpixxCoords()`에서 터치로 인식되기 전에 `TOUCHPixx` 패널 좌표가 안정 상태를 유지해야 하는 지속 시간(초)입니다.
- `isPressed`: 터치 패널이 현재 눌려 있으면 `1`입니다.
- `touchX`, `touchY`: 현재 터치 좌표입니다. 자세한 내용은 `GetTouchpixxCoordinates`를 참고하십시오.
- `logRunning`: `TOUCHPixx` 활동이 RAM 버퍼에 기록(logging)되고 있으면 `1`입니다.
- `logContinuous`: 패널 터치 중 200Hz로 연속적인 위치/타임태그(timetag) 갱신이 기록되면 `1`, 로그 기록이 초기 누름(press) 및 뗌(release) 이벤트만 반환하면 `0`입니다.
- `bufferBaseAddress`: Datapixx 내부의 수집 데이터 버퍼 시작 주소(base address)입니다.
- `bufferSize`: 수집 데이터 버퍼의 바이트 수입니다.
- `numBufferFrames`: 수집 데이터 버퍼에 들어가는 총 샘플 수입니다.
- `currentWriteFrame`: 다음에 수집될 샘플이 기록될 버퍼 프레임입니다.
- `currentReadFrame`: 다음 `ReadTouchpixxLog` 호출에서 읽히게 될 버퍼 프레임입니다.
- `newLogFrames`: `currentWriteFrame - currentReadFrame`입니다. 언더플로(underflow)를 일으키지 않고 다음 `ReadTouchpixxLog` 호출로 읽을 수 있는 최대 프레임 수입니다.
- `numLogUnderflows`: `SetTouchpixxLog` 이후 발생한 `ReadTouchpixxLog` 언더플로(underflow) 횟수입니다. 자세한 내용은 `ReadTouchpixxLog`를 참고하십시오.

예시는 `Touchpixx*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`EnableTouchpixx`, `GetTouchpixxCoordinates`, `SetTouchpixxLog`
