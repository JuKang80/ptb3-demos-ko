# PsychHID('KbQueueFlush') — 키보드 큐 비우기

- 원문: https://psychtoolbox.org/docs/PsychHID-KbQueueFlush
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (핵심 전부)

```matlab
[navail] = PsychHID('KbQueueFlush' [, deviceIndex][, flushType=1])
```

큐에서 채점된(scored) 키보드 이벤트와 채점되지 않은(unscored) 키보드 이벤트를 전부 비워요(flush).

반환값 `navail`은 비우기가 일어나기 전에 키보드 이벤트 버퍼에 있던 이벤트 개수예요.

- `flushType`이 0이면 현재 큐에 쌓인 이벤트 개수만 반환해요.
- `flushType`이 1이면 KbQueueCheck가 반환하는 이벤트만 비워요. 기본값이에요.
- `flushType`이 2이면 KbQueueGetEvent가 반환하는 이벤트만 비워요.
- `flushType`이 3이면 KbQueueCheck와 KbQueueGetEvent 둘 다 반환하는 이벤트를 비워요.
- `flushType & 4`이면 유효하게 매핑된 ASCII `CookedKey` 필드를 가진 키 누름 이벤트 개수만 반환해요.

이 함수를 쓰려면 먼저 PsychHID('KbQueueCreate')를 호출해야 해요.

선택 인자 `deviceIndex`는 큐를 비울 HID 입력 장치의 인덱스예요. 생략하면 기본 장치의 큐를 비워요.

## 같이 보기
KbQueueCreate, KbQueueStart, KbQueueStop, KbQueueCheck, KbQueueRelease
