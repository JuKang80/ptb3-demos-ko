# CedrusResponseBox('GetButtons') — 큐에서 다음 버튼 이벤트 가져오기

이벤트 큐에 대기 중인 다음 버튼 누름·뗌(또는 TTL·VoiceKey) 이벤트를 비차단 방식으로 하나 꺼내 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
evt = CedrusResponseBox('GetButtons', boxHandle);
if ~isempty(evt) && evt.action == 1
    pressedButton = evt.button;  % 눌린 버튼 번호(1~8)
    rawSec = evt.rawtime;        % 반응시간 타이머 기준 시각(초)
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CedrusResponseBox('Open')`이 반환한 반응 박스 핸들 | 필수 |

## 주의할 점

- 대기 중인 이벤트가 없으면 빈 값(`[]`)을 즉시 반환하므로 루프 안에서 폴링할 때 적합합니다.
- 반환 구조체 필드는 `raw`(원시 바이트), `port`(`0`=버튼·스캐너 트리거, `1`=RJ-45 TTL, `2`=VoiceKey), `action`(`1`=누름/High/음성 시작, `0`=뗌/Low/음성 종료), `button`(1~8), `buttonID`(RB-530 전용 버튼명), `rawtime`(리셋 이후 초, ms 해상도)입니다.
- `evt.rawtime`은 박스 내부 타이머 기준이므로 `GetSecs` 타임스탬프와 직접 비교할 수 없습니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('WaitButtons')](CedrusResponseBox-WaitButtons.md), [CedrusResponseBox('WaitButtonPress')](CedrusResponseBox-WaitButtonPress.md), [CedrusResponseBox('FlushEvents')](CedrusResponseBox-FlushEvents.md)</sub>
