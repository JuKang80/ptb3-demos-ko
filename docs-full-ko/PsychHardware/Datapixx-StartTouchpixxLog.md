# Datapixx('StartTouchpixxLog') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-StartTouchpixxLog
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('StartTouchpixxLog') — TOUCHPixx 터치 패널 활동 로깅 시작](../../docs/PsychHardware/Datapixx-StartTouchpixxLog.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('StartTouchpixxLog');
```

TOUCHPixx 터치 패널 활동 로깅을 시작합니다. TOUCHPixx 컨트롤러는 패널 눌림을 기다리며 5kHz 이상의 속도로 패널을 폴링(polling)합니다. 패널 눌림이 감지되면 `SetTouchpixxLog`로 지정된 로그 버퍼에 터치 타임태그(timetag)가 x, y 좌표와 함께 저장됩니다. 연속 로깅(continuous logging)이 활성화된 경우, 후속 타임태그와 좌표가 200Hz로 기록됩니다. 패널 압력이 해제되면 최종 타임태그와 `(0,0)` 좌표가 기록됩니다. `GetTouchpixxStatus`가 반환하는 `newLogFrames`는 마지막 `ReadTouchpixxLog` 호출 이후 기록된 전이(transition) 횟수를 나타냅니다.

처음 `StartTouchpixxLog`를 호출하기 전에는 반드시 `SetTouchpixxLog`를 호출하여 로그를 초기화하고 비워야 합니다. `SetTouchpixxLog`를 한 번 호출한 이후에는 `StartTouchpixxLog`와 `StopTouchpixxLog`를 여러 번 호출하여 로깅을 활성화하거나 비활성화할 수 있습니다.

TOUCHPixx 서브시스템은 디지털 입력(Digital Input) 리소스의 일부를 사용합니다. 구체적으로, TOUCHPixx 로깅은 디지털 입력 로깅과 동시에 사용할 수 없습니다.

예시는 `Touchpixx*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`EnableTouchpixx`, `GetTouchpixxCoordinates`, `SetTouchpixxLog`, `StopTouchpixxLog`, `ReadTouchpixxLog`, `EnableTouchpixxLogContinuousMode`, `GetTouchpixxStatus`
