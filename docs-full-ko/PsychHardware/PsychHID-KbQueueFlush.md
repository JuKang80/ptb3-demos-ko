# PsychHID('KbQueueFlush') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-KbQueueFlush
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('KbQueueFlush') — 키보드 이벤트 큐 비우기](../../docs/PsychHardware/PsychHID-KbQueueFlush.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
[navail] = PsychHID('KbQueueFlush' [, deviceIndex][, flushType=1])
```

큐에서 기록 완료(scored) 및 미기록(unscored) 키보드 이벤트를 모두 비웁니다.

비우기(flush)가 수행되기 전에 키보드 이벤트 버퍼에 들어 있던 이벤트 수 `navail`을 반환합니다.

- `flushType`이 `0`이면 큐를 비우지 않고 현재 큐에 쌓여 있는 이벤트 수만 반환합니다.
- `flushType`이 `1`이면 `KbQueueCheck`가 반환하는 이벤트만 비웁니다. 이것이 기본값입니다.
- `flushType`이 `2`이면 `KbQueueGetEvent`가 반환하는 이벤트만 비웁니다.
- `flushType`이 `3`이면 `KbQueueCheck`와 `KbQueueGetEvent`가 반환하는 이벤트를 모두 비웁니다.
- `flushType & 4`가 참이면 유효하게 매핑된 ASCII `CookedKey` 필드를 가진 키 누름(key-press) 이벤트의 개수만 반환합니다.

이 루틴을 호출하기 전에 `PsychHID('KbQueueCreate')`를 먼저 호출해야 합니다.

선택적 인자인 `deviceIndex`는 큐를 비울 HID 입력 장치의 인덱스입니다. 생략하면 기본 장치의 큐를 비웁니다.

### 참고 항목

`KbQueueCreate`, `KbQueueStart`, `KbQueueStop`, `KbQueueCheck`, `KbQueueRelease`
