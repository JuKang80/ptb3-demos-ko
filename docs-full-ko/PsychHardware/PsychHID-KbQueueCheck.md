# PsychHID('KbQueueCheck') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-KbQueueCheck
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('KbQueueCheck') — 키보드 이벤트 큐 상태 확인](../../docs/PsychHardware/PsychHID-KbQueueCheck.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
[keyIsDown, firstKeyPressTimes, firstKeyReleaseTimes, lastKeyPressTimes, lastKeyReleaseTimes] = PsychHID('KbQueueCheck' [, deviceIndex])
```

장치가 생성한 키보드 또는 버튼 이벤트가 있는지 큐를 확인합니다.

이 루틴을 호출하기 전에 `PsychHID('KbQueueCreate')`를 먼저 호출해야 하며, 이벤트가 반환되려면 그다음에 `PsychHID('KbQueueStart')`도 호출해야 합니다.

선택적 인자인 `deviceIndex`는 큐를 확인할 HID 입력 장치의 인덱스입니다. 생략하면 기본 장치의 큐를 확인합니다.

### 참고 항목

`KbQueueCreate`, `KbQueueStart`, `KbQueueStop`, `KbQueueFlush`, `KbQueueRelease`
