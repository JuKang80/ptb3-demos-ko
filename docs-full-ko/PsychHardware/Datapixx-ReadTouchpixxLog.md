# Datapixx('ReadTouchpixxLog') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-ReadTouchpixxLog
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('ReadTouchpixxLog') — TOUCHPixx 터치 로그 데이터 읽기](../../docs/PsychHardware/Datapixx-ReadTouchpixxLog.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
[logCoords, logTimetags, underflow] = Datapixx('ReadTouchpixxLog' [, numFrames]);
```

Datapixx 내부 로그 버퍼에서 로컬 호스트로 `TOUCHPixx` 터치 패널 활동 기록을 업로드합니다.

- `numFrames`: 업로드할 프레임 수이며, `GetTouchpixxStatus`가 반환하는 `newLogFrames`를 초과해서는 안 됩니다. `numFrames` 인자를 생략하면 `ReadTouchpixxLog`는 남아 있는 모든 기록된 데이터를 반환합니다.
- `logCoords`: x/y 터치 좌표를 담은 2개의 행과 각 터치 데이터 항목당 하나의 열로 구성된 2D 배열입니다. 각 x/y 좌표의 범위는 `0`에서 `1`입니다. 좌표 공간의 원점은 터치 패널의 왼쪽 위 모서리입니다. 패널 터치가 중단되면 `(0, 0)`이 반환됩니다.
- `logTimetags`: `logData`의 해당 터치 또는 해제(release)가 발생한 시점을 나타내는 수집 타임태그(timetag)의 행 벡터입니다. 타임태그는 Datapixx 전원이 켜진 이후 경과한 배정밀도(double precision) 초 단위입니다. 자극 제시 시점에 `SetMarker()`를 호출한 다음 기록된 타임태그에서 `GetMarker()`를 빼서 반응 시간을 계산할 수 있습니다.
- `underflow`: `ReadTouchpixxLog` 호출이 너무 많은 프레임을 읽으면 `1`로 설정됩니다. `GetTouchpixxStatus`가 반환하는 `newLogFrames` 필드는 `ReadTouchpixxLog`로 읽을 수 있는 최대 프레임 수를 나타냅니다. 이 프레임 수보다 많이 읽으면 언더플로(underflow)가 발생하며 기록된 데이터에 오류가 생깁니다. `underflow` 플래그를 반환하는 것 외에도 `GetTouchpixxStatus`가 반환하는 `numLogUnderflows` 필드가 증가합니다.

예시는 `Touchpixx*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`EnableTouchpixx`, `GetTouchpixxCoordinates`, `SetTouchpixxLog`, `StartTouchpixxLog`, `StopTouchpixxLog`, `EnableTouchpixxLogContinuousMode`, `GetTouchpixxStatus`
