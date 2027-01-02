# CedrusResponseBox('FlushEvents') — 대기 이벤트 비우기 및 현재 상태 조회

큐에 쌓인 이전 버튼 누름·뗌 이벤트를 모두 비우고, 필요하면 모든 버튼·TTL 라인·VoiceKey의 현재 누름 상태를 행렬로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
status = CedrusResponseBox('FlushEvents', boxHandle);  % 이전 이벤트 삭제 후 현재 상태 확인
if any(status(1, :))
    disp('참가자가 아직 버튼을 누르고 있습니다.');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CedrusResponseBox('Open')`이 반환한 반응 박스 핸들 | 필수 |
| `status` *(반환)* | `3×8` 현재 상태 행렬(1행: 푸시버튼 1~8, 2행: RJ-45 TTL 라인, 3행: VoiceKey) | 반환 생략 가능 |

## 주의할 점

- 시행 시작 직전에 호출해 이전 시행의 잔여 입력이 새 시행의 반응으로 기록되는 것을 방지합니다.
- 반환값 `status`는 정확한 반응 시각은 제공하지 않지만, 참가자가 버튼을 누르고 있는지 즉시 확인할 때 유용합니다(RB-530 기준 1행 순서는 `[top, (미할당/스캐너 트리거), left, middle, right, bottom]`).

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('ClearQueues')](CedrusResponseBox-ClearQueues.md), [CedrusResponseBox('GetButtons')](CedrusResponseBox-GetButtons.md)</sub>
