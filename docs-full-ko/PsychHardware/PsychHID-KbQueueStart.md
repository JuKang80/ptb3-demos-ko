# PsychHID('KbQueueStart') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-KbQueueStart
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('KbQueueStart') — 입력 이벤트 큐 수집 시작](../../docs/PsychHardware/PsychHID-KbQueueStart.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
PsychHID('KbQueueStart' [, deviceIndex])
```

장치가 생성하는 입력 이벤트를 수집하는 큐를 시작합니다.
이 루틴을 호출하기 전에 반드시 `PsychHID('KbQueueCreate')`를 먼저 호출해야 합니다.
선택 인자 `deviceIndex`는 큐를 시작할 HID 입력 장치의 인덱스입니다. 생략하면 기본 장치의 큐가 시작됩니다.

### 참고

`KbQueueCreate`, `KbQueueStop`, `KbQueueCheck`, `KbQueueFlush`, `KbQueueRelease`
