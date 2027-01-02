# PsychHID('KbQueueFlush') — 키보드 이벤트 큐 비우기

> 📘 원문 번역본: [PsychHID('KbQueueFlush') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-KbQueueFlush.md)

입력 이벤트 큐에 쌓여 있는 채점(scored)·미채점(unscored) 이벤트를 비우고, 비우기 전에 들어 있던 이벤트 개수를 반환합니다.

## 자주 쓰는 예시

```matlab
nCleared = PsychHID('KbQueueFlush', deviceIndex, 3);   % Check·GetEvent 큐 모두 비우기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 큐를 비울 HID 입력 장치 인덱스 | 기본 장치 큐 |
| `flushType` | 동작 모드(`0`=개수만 조회, `1`=`KbQueueCheck`용 비우기, `2`=`KbQueueGetEvent`용 비우기, `3`=둘 다 비우기, `& 4`=유효 ASCII `CookedKey` 누름 수만 반환) | `1` |
| `navail` *(반환)* | 비우기 직전 버퍼에 대기 중이던 이벤트 개수 | — |

## 주의할 점

- 호출 전에 반드시 `PsychHID('KbQueueCreate')`로 큐가 생성되어 있어야 합니다.
- `KbQueueGetEvent`를 함께 사용하는 스크립트에서는 기본값(`1`)만으로는 `GetEvent` 버퍼가 비워지지 않으므로 `flushType`에 `2` 또는 `3`을 지정합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-KbQueueFlush](https://psychtoolbox.org/docs/PsychHID-KbQueueFlush) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('KbQueueCreate')](PsychHID-KbQueueCreate.md), [PsychHID('KbQueueStart')](PsychHID-KbQueueStart.md), [PsychHID('KbQueueStop')](PsychHID-KbQueueStop.md), [PsychHID('KbQueueCheck')](PsychHID-KbQueueCheck.md), [PsychHID('KbQueueGetEvent')](PsychHID-KbQueueGetEvent.md), [PsychHID('KbQueueRelease')](PsychHID-KbQueueRelease.md)</sub>
