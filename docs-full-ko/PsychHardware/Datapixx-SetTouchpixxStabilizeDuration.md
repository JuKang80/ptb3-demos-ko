# Datapixx('SetTouchpixxStabilizeDuration') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetTouchpixxStabilizeDuration
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetTouchpixxStabilizeDuration') — TOUCHPixx 좌표 안정화 시간 설정](../../docs/PsychHardware/Datapixx-SetTouchpixxStabilizeDuration.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetTouchpixxStabilizeDuration', duration);
```

`GetTouchpixxCoordinates`에서 터치로 인식되기 전에 TOUCHPixx 패널 좌표가 안정적으로 유지되어야 하는 지속 시간(초)을 설정합니다. 감압식(resistive) 패널을 부드러운 물체(예: 손가락)로 매우 가볍게 터치하면 패널이 계산한 x/y 터치 좌표에 약간의 지터(jitter)가 발생할 수 있습니다. `GetTouchpixxCoordinates`가 반환하는 데이터에서 이러한 지터를 제거하기 위해, 측정된 x/y 좌표가 터치로 인식되기 전에 안정적이어야 하는 시간 구간을 지정할 수 있습니다. 이 매개변수의 초기값은 `0`이며, 이 경우 필터링되지 않은 x/y 좌표를 반환합니다. 적절한 값은 `0.01`(10밀리초)입니다.

이 기능은 `GetTouchpixxCoordinates`가 반환하는 좌표에만 영향을 미칩니다. 로깅으로 반환되는 값은 필터링되지 않습니다. 안정화는 소프트웨어에서 구현되므로, 안정화 기간 동안 `GetTouchpixxCoordinates`를 반복적으로 호출해야 합니다.

예시는 `Touchpixx*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`EnableTouchpixx`, `GetTouchpixxCoordinates`, `SetTouchpixxLog`, `GetTouchpixxStatus`
