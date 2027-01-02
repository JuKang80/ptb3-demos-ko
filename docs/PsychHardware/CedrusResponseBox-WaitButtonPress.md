# CedrusResponseBox('WaitButtonPress') — 버튼 누름 이벤트만 대기

참가자가 반응 박스 버튼을 누를 때까지 대기하고, 버튼 뗌(release) 이벤트는 무시한 채 누름 이벤트 구조체만 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
CedrusResponseBox('FlushEvents', boxHandle);               % 이전 잔여 이벤트 제거
evt = CedrusResponseBox('WaitButtonPress', boxHandle);     % 버튼 누름만 대기
fprintf('선택한 버튼: %d\n', evt.button);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CedrusResponseBox('Open')`이 반환한 반응 박스 핸들 | 필수 |

## 주의할 점

- `WaitButtons`와 반환 구조체 형식은 동일하지만, 버튼 뗌(`action == 0`) 이벤트는 자동으로 버리고 누름(`action == 1`)만 반환합니다.
- 대기 중에는 MATLAB 실행이 차단되므로, 시행 시작 전에 `FlushEvents`나 `ClearQueues`로 이전 입력을 비워 두는 것이 안전합니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('WaitButtons')](CedrusResponseBox-WaitButtons.md), [CedrusResponseBox('GetButtons')](CedrusResponseBox-GetButtons.md), [CedrusResponseBox('FlushEvents')](CedrusResponseBox-FlushEvents.md)</sub>
