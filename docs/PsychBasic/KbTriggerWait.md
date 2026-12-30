# KbTriggerWait — 트리거 키 누름 기다리기

> 📘 원문 번역본: [KbTriggerWait — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbTriggerWait.md)

지정한 트리거 키가 하나 이상 눌릴 때까지 USB-HID 이벤트 큐로 대기하고 첫 누름 시각을 초 단위로 반환합니다. 짧게 눌림 신호를 보내는 외부 트리거 장치에서도 신호를 안정적으로 감지합니다.

## 자주 쓰는 예시

```matlab
triggerKeys = [KbName('t'), KbName('ESCAPE')];  % 트리거 't' 또는 ESCAPE 키 지정
triggerTime = KbTriggerWait(triggerKeys);       % 첫 트리거 입력 시각(초) 기록
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `keyCode` | 대기할 트리거 키의 키코드 (또는 키코드 벡터) | 필수 |
| `deviceNumber` | 트리거를 받을 USB-HID 장치 번호 (키보드·키패드·마우스 등 버튼 장치 지정 가능) | 첫 번째 USB-HID 키보드 장치 |

## 주의할 점

- **기존 키보드 큐와 충돌**: `KbQueueCreate`로 만든 큐가 활성 상태인 동안에는 사용할 수 없으므로 먼저 `KbQueueRelease`로 해제해야 합니다.
- **장치 번호와 큐 용량**: `deviceNumber`에 `-1`을 넘겨도 모든 키보드가 감지되지 않습니다. 내부 큐 용량이 8개 이벤트로 제한되어 폴링 사이에 트리거가 여러 번 들어와 오버플로되면 가장 이른 이벤트가 밀려나고 큐에 남은 가장 이른 시각을 반환합니다.
- **Ctrl-C 응답성 및 구형 MATLAB**: 대기 중 MATLAB이 `Ctrl-C` 인터럽트에 잘 반응하지 않을 수 있습니다(인터럽트 응답성이 중요하면 `KbQueueWait` 사용). Windows의 MATLAB R2007a 미만에서는 `KbCheck` 기반 대체 동작으로 실행됩니다.

---
<sub>출처: [psychtoolbox.org/docs/KbTriggerWait](https://psychtoolbox.org/docs/KbTriggerWait) · 확인: 2026-12-23 · 관련: [KbQueueWait](KbQueueWait.md), [KbCheck](KbCheck.md), [KbWait](KbWait.md), [GetChar](GetChar.md), [CharAvail](CharAvail.md), [KbDemo](../PsychDemos/KbDemo.md), [PsychHID](../PsychHardware/PsychHID.md)</sub>
