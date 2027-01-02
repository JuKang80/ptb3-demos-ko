# CedrusResponseBox('WaitButtons') — 다음 버튼 이벤트가 올 때까지 대기

이벤트 큐에 버튼 누름·뗌(또는 TTL·VoiceKey) 이벤트가 들어올 때까지 대기한 뒤 해당 이벤트 구조체를 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
CedrusResponseBox('FlushEvents', boxHandle);          % 이전 이벤트 비우기
evt = CedrusResponseBox('WaitButtons', boxHandle);    % 누름 또는 뗌 이벤트 대기
fprintf('버튼 %d, 동작 %d\n', evt.button, evt.action);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CedrusResponseBox('Open')`이 반환한 반응 박스 핸들 | 필수 |

## 주의할 점

- 반환 구조체 필드(`raw`, `port`, `action`, `button`, `buttonID`, `rawtime` 등)는 `GetButtons`와 동일합니다.
- 버튼 뗌(`action == 0`) 이벤트도 그대로 반환하므로, 버튼 누름만 기다리려면 `WaitButtonPress`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('WaitButtonPress')](CedrusResponseBox-WaitButtonPress.md), [CedrusResponseBox('GetButtons')](CedrusResponseBox-GetButtons.md), [CedrusResponseBox('FlushEvents')](CedrusResponseBox-FlushEvents.md)</sub>
