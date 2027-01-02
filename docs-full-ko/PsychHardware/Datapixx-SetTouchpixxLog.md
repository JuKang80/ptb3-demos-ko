# Datapixx('SetTouchpixxLog') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetTouchpixxLog
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetTouchpixxLog') — TOUCHPixx 터치 패널 로깅 설정](../../docs/PsychHardware/Datapixx-SetTouchpixxLog.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetTouchpixxLog' [, bufferBaseAddress=12e6] [, numBufferFrames=1000]);
```

TOUCHPixx 터치 패널 로깅을 설정합니다. TOUCHPixx 컨트롤러는 패널 누름을 기다리며 5kHz 이상의 속도로 패널을 폴링(poll)합니다. 패널 누름이 감지되면 터치 타임태그(timetag)가 x, y 좌표와 함께 로그 버퍼에 저장됩니다. 연속 로깅(continuous logging)이 활성화되어 있으면 이후의 타임태그와 좌표가 200Hz로 기록됩니다. 패널 압력이 해제되면 최종 타임태그와 `(0, 0)` 좌표가 기록됩니다.

- `bufferBaseAddress`: Datapixx 내부에서 기록된 데이터를 보관할 RAM 버퍼의 시작 주소를 지정합니다. `StartTouchpixxLog`를 호출한 후 이 주소에서 기록된 데이터를 업로드하려면 `ReadTouchpixxLog`를 사용하십시오.
- `numBufferFrames`: Datapixx RAM 내 로그 버퍼의 원하는 크기를 지정합니다. 이 버퍼는 순환 버퍼(circular buffer)이므로 연속적인 `ReadTouchpixxLog` 호출 사이에 기록되는 모든 전이(transition)를 담을 수 있을 만큼 충분히 커야 합니다. `GetTouchpixxStatus`가 반환하는 `newLogFrames`는 마지막 `ReadTouchpixxLog` 호출 이후 기록된 전이 수를 나타냅니다.

`StartTouchpixxLog`를 처음 호출하기 전에는 로그를 초기화하고 비우기 위해 반드시 `SetTouchpixxLog`를 먼저 호출해야 합니다. `SetTouchpixxLog`를 한 번 호출한 이후에는 `StartTouchpixxLog`와 `StopTouchpixxLog`를 여러 번 호출하여 로깅을 활성화하고 비활성화할 수 있습니다.

TOUCHPixx 서브시스템은 디지털 입력(Digital Input) 리소스의 일부를 사용합니다. 구체적으로, TOUCHPixx 로깅은 디지털 입력 로깅과 동시에 사용할 수 없습니다.

예시는 `Touchpixx*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`EnableTouchpixx`, `GetTouchpixxCoordinates`, `StartTouchpixxLog`, `StopTouchpixxLog`, `ReadTouchpixxLog`, `EnableTouchpixxLogContinuousMode`, `GetTouchpixxStatus`
