# KbTriggerWait — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbTriggerWait
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbTriggerWait — 트리거 키 누름 기다리기](../../docs/PsychBasic/KbTriggerWait.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
secs = KbTriggerWait(keyCode, [deviceNumber])
```

하나 이상의 트리거 키가 눌릴 때까지 기다린 뒤, 첫 번째 키 눌림 시각을 초 단위로 반환합니다. `keyCode` 인자는 키 인덱스의 벡터가 될 수 있습니다. 예를 들어 `'t'` 키를 트리거로 확인하려면 `KbTriggerWait(KbName('t'))`를 사용하고, `'t'` 키와 Escape 키를 함께 확인하려면 `KbTriggerWait([KbName('t'), KbName('ESCAPE')])`를 사용합니다.

`KbQueueCreate`로 생성한 큐가 존재하는 동안에는 `KbTriggerWait`를 사용할 수 없습니다. 기존 큐를 종료하려면 `KbQueueRelease`를 사용합니다.

MS-Windows의 R2007a 이전 MATLAB 버전에서는 이 함수가 관심 있는 트리거를 감지하기 위해 `KbCheck`를 사용하는 것을 대신하는 편리한 대체 수단으로만 동작합니다.

이 함수는 키가 눌린 상태를 아주 짧게만 보고하는 장치에서도 트리거를 안정적으로 감지할 수 있게 해 줍니다. `KbCheck`는 키가 눌린 상태를 포착할 만큼 충분히 자주 폴링(poll)하지 못할 수 있으므로 이러한 장치에서는 신뢰성이 떨어집니다.

`KbTriggerWait`는 USB 장치의 HID(Human Interface Device) 클래스를 읽기 위한 범용 함수인 `PsychHID`를 사용합니다. `KbCheck`와 달리, 트리거 키(다른 키는 제외)에 관한 키보드 이벤트를 수신하는 큐를 시작한 뒤, 현재 키 상태 대신 이 큐를 주기적으로 폴링합니다. 이론적으로는 이를 통해 트리거 키 눌림 시각도 더 정확하게 보고할 수 있습니다. 그러나 마지막 폴링 이후 여러 개의 트리거 이벤트가 발생한 경우, 제한된 용량(8개 이벤트)의 큐에서 가장 이른 이벤트의 타임스탬프가 이미 밀려나 유실되었을 수 있습니다. 이 경우 큐에 남아 있는 이벤트 중 가장 이른 이벤트의 시각이 보고됩니다. 폴링 빈도는 `KbCheck`와 동일하므로, 큐 오버플로로 인해 가장 이른 이벤트의 타임스탬프가 손실된 경우라 하더라도 타이밍 측면에서는 평균적으로 더 정확합니다.

`KbTriggerWait`는 기본적으로 첫 번째 USB-HID 키보드 장치를 검사합니다. 컴퓨터에 여러 대의 키보드가 연결되어 있다면 선택적으로 `'deviceNumber'`를 전달해 다른 키보드를 검사할 수 있습니다. 이 함수는 키패드, 마우스, 또는 버튼이나 키가 있는 다른 HID 장치의 버튼 누름을 기다리는 데도 사용할 수 있습니다.

`deviceNumber`로 `-1`을 전달해도 모든 키보드가 감지되지는 않습니다.

이 함수의 한 가지 단점은 MATLAB이 `Ctrl-C` 인터럽트에 상대적으로 잘 반응하지 않게 된다는 점입니다. 이 측면에서는 `KbQueueWait`가 더 나은 선택이지만 사용하기는 더 복잡합니다.

---

### 관련 항목 (See also)

`KbQueueWait`, `KbCheck`, `KbWait`, `GetChar`, `CharAvail`, `KbDemo`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbTriggerWait.m`
