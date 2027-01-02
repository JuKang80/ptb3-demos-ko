# Datapixx('GetTouchpixxCoordinates') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetTouchpixxCoordinates
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetTouchpixxCoordinates') — TOUCHPixx 현재 터치 좌표 읽기](../../docs/PsychHardware/Datapixx-GetTouchpixxCoordinates.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
coordinates = Datapixx('GetTouchpixxCoordinates');
```

현재 터치되고 있는 `TOUCHPixx`의 x/y 위치를 담은 2원소 벡터를 반환합니다. 각 x/y 좌표의 범위는 0부터 1까지입니다. 좌표 공간의 원점은 터치 패널의 왼쪽 상단 모서리입니다. 패널이 현재 터치되고 있지 않으면 `(0,0)`이 반환됩니다. `SetTouchpixxStabilizeDuration`으로 필요한 최소 터치 지속 시간을 지정할 수 있습니다. 예시는 `Touchpixx*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`EnableTouchpixx`, `SetTouchpixxStabilizeDuration`, `SetTouchpixxLog`, `GetTouchpixxStatus`
