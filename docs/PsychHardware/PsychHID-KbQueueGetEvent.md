# PsychHID('KbQueueGetEvent') — 큐에서 개별 입력 이벤트 꺼내기

> 📘 원문 번역본: [PsychHID('KbQueueGetEvent') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-KbQueueGetEvent.md)

HID 입력 이벤트 큐에서 가장 오래된 이벤트 1개를 구조체로 꺼내고, 큐에 남은 이벤트 개수를 함께 반환합니다.

## 자주 쓰는 예시

```matlab
[evt, nRemain] = PsychHID('KbQueueGetEvent', deviceIndex, 0.05);
if ~isempty(evt) && evt.Pressed
    fprintf('Keycode=%d, Time=%.4f\n', evt.Keycode, evt.Time);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 조회할 HID 입력 장치 인덱스 | 기본 장치 큐 |
| `maxWaitTimeSecs` | 새 이벤트 최대 대기 시간(초; `0`이면 즉시 폴링) | `0` |
| `event` *(반환)* | 가장 오래된 이벤트 구조체(`Type`, `Time`, `Keycode`, `Pressed`, `CookedKey`, `ButtonStates`, `Motion`, `X`, `Y`, `NormX`, `NormY`, `Valuators`); 이벤트가 없으면 `[]` | — |
| `navail` *(반환)* | 현재 이벤트를 꺼낸 뒤 큐에 남아 있는 이벤트 개수 | — |

## 주의할 점

- 호출 전에 `PsychHID('KbQueueCreate')`와 `PsychHID('KbQueueStart')`를 먼저 실행해야 합니다.
- `event.Type`은 `0`(키·버튼 누름/뗌), `1`(포인터·축 움직임), `2`/`3`/`4`(터치 시작·변화·종료), `5`(터치 시퀀스 끊김)를 나타냅니다. `Type==5`를 받으면 버퍼를 비우고 해당 시행을 무효 처리하는 등 복구 절차를 수행합니다.
- `ButtonStates`(처음 32개 버튼), `NormX`/`NormY`, `Valuators` 3번째 이후 요소는 운영체제·창 시스템(Linux X11/Wayland, Windows 등)과 장치에 따라 동작이 다르므로 이식성을 전제하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-KbQueueGetEvent](https://psychtoolbox.org/docs/PsychHID-KbQueueGetEvent) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('KbQueueCreate')](PsychHID-KbQueueCreate.md), [PsychHID('KbQueueStart')](PsychHID-KbQueueStart.md), [PsychHID('KbQueueStop')](PsychHID-KbQueueStop.md), [PsychHID('KbQueueFlush')](PsychHID-KbQueueFlush.md), [PsychHID('KbQueueRelease')](PsychHID-KbQueueRelease.md)</sub>
