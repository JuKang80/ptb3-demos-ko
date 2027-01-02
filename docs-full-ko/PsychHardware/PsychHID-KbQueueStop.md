# PsychHID('KbQueueStop') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-KbQueueStop
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('KbQueueStop') — 입력 이벤트 큐 수집 중단](../../docs/PsychHardware/PsychHID-KbQueueStop.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
PsychHID('KbQueueStop' [, deviceIndex])
```

큐의 입력 이벤트 수집을 중단합니다.
이 함수를 호출하기 전에 반드시 `PsychHID('KbQueueCreate')`를 먼저 호출해야 합니다.
선택 인자 `deviceIndex`는 큐를 중단할 HID 입력 장치의 인덱스입니다. 생략하면 기본 장치의 큐가 중단됩니다.

### 참고

`KbQueueCreate`, `KbQueueStart`, `KbQueueCheck`, `KbQueueFlush`, `KbQueueRelease`
