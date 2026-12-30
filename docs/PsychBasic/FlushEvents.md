# FlushEvents — 이벤트 큐에 쌓인 키 입력 이벤트 비우기

> 📘 원문 번역본: [FlushEvents — 원문 충실 번역](../../docs-full-ko/PsychBasic/FlushEvents.md)

시스템 이벤트 큐에 대기 중인 이벤트를 모두 제거합니다. 하위 호환을 위해 여러 이벤트 이름 인자를 받지만 실제로는 키 입력 이벤트만 제거합니다.

## 자주 쓰는 예시

```matlab
FlushEvents;                                    % 대기 중인 키 입력 이벤트 모두 제거
FlushEvents('keyDown');                         % 'keyDown' 지정으로 키 입력 이벤트 제거
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `eventType, ...` | 제거할 이벤트 유형 문자열 (`'mouseUp'`, `'mouseDown'`, `'keyDown'`, `'autoKey'`, `'update'` 등, 순서 무관, 빈 문자열 `''` 무시) | 대기 중인 키 입력 이벤트 제거 |

## 주의할 점

- PTB-2 호환을 위해 마우스·업데이트 이벤트 문자열도 인자로 허용하지만, 실제로는 `'keyDown'`을 넘기거나 인자를 생략했을 때 키 입력 이벤트만 제거하며 그 외 이벤트는 지원하지 않습니다.
- `GetChar`·`CharAvail` 계열의 제약과 더 나은 키 입력 처리 대안은 `help ListenChar`와 `KbQueueFlush`를 함께 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/FlushEvents](https://psychtoolbox.org/docs/FlushEvents) · 확인: 2026-12-25 · 관련: [GetChar](GetChar.md), [CharAvail](CharAvail.md), [ListenChar](ListenChar.md), [KbQueueFlush](KbQueueFlush.md)</sub>
