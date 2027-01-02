# CedrusResponseBox('ClearQueues') — Cedrus 반응 박스 이벤트 큐 비우기

Cedrus 반응 박스(`handle`)의 내부 이벤트 큐와 수신 버퍼에 남아 있는 이전 버튼 데이터를 모두 비워 새 시행을 깔끔하게 준비하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
CedrusResponseBox('ClearQueues', boxHandle);  % 이전 시행의 잔여 버튼 이벤트 모두 삭제
evt = CedrusResponseBox('GetButtons', boxHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CedrusResponseBox('Open')`이 반환한 반응 박스 핸들 | 필수 |

## 주의할 점

- 시행 시작 직전에 호출하면 참가자가 자극 제시 전에 미리 누른 버튼 입력이 다음 시행의 반응으로 잘못 기록되는 것을 막을 수 있습니다.
- 큐에 대기 중이던 모든 미처리 이벤트가 즉시 폐기되므로, 필요한 이전 반응 데이터를 먼저 읽어 들인 뒤 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('GetButtons')](CedrusResponseBox-GetButtons.md), [CedrusResponseBox('Close')](CedrusResponseBox-Close.md)</sub>
