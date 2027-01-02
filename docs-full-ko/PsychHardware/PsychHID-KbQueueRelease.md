# PsychHID('KbQueueRelease') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-KbQueueRelease
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('KbQueueRelease') — 입력 이벤트 큐 자원 해제](../../docs/PsychHardware/PsychHID-KbQueueRelease.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
PsychHID('KbQueueRelease' [, deviceIndex])
```

`PsychHID('KbQueueCreate')`가 할당한 큐와 기타 자원을 해제합니다.
선택 인자 `deviceIndex`는 큐를 해제할 HID 입력 장치의 인덱스입니다. 생략하면 기본 장치의 큐가 해제됩니다.

### 참고

`KbQueueCreate`, `KbQueueStart`, `KbQueueStop`, `KbQueueCheck`, `KbQueueFlush`
