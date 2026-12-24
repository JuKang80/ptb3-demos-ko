# KbTriggerWait — 트리거 키 누름 기다리기

- 원문: https://psychtoolbox.org/docs/KbTriggerWait
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
secs = KbTriggerWait(keyCode, [deviceNumber])
```

트리거 키가 하나 이상 눌릴 때까지 기다리고 첫 키 누름 시각을 초 단위로 반환해요. `keyCode`는 키 인덱스 벡터일 수 있어요. 예를 들어 't'와 ESCAPE 키를 함께 기다리려면 `KbTriggerWait([KbName('t'), KbName('ESCAPE')])`처럼 써요.

[역주] 원문의 't' 단독 예시는 `KbTriggerWait(KbName`에서 끊겨 있어요. 위 ESCAPE 병행 예시로 형태를 확인할 수 있어요.

- KbQueueCreate로 만든 큐가 존재하는 동안에는 쓸 수 없어요. 그런 큐는 KbQueueRelease로 종료하세요.
- MS-Windows에서 R2007a보다 오래된 MATLAB에서는 KbCheck로 트리거를 감지하는 편의 대체재로만 동작해요.

## 왜 큐를 쓰나
- 키가 눌렸다고 아주 짧게만 보고하는 장치에서도 트리거를 reliably 감지하려고 해요. KbCheck는 폴링이 충분히 잦지 않아 눌린 상태를 놓칠 수 있어요.
- USB HID(Human Interface Device) 장치 읽기용 범용 함수 PsychHID를 써요. 현재 키 상태를 폴링하는 KbCheck와 달리, 트리거 키(그 외 키는 제외) 이벤트를 받는 큐를 시작해 주기적으로 폴링해요. 그래서 트리거 키 누름 시각도 더 정확할 수 있어요.
- 다만 마지막 폴링 이후 트리거 이벤트가 여럿 발생하면, 가장 이른 이벤트의 타임스탬프가 용량 제한(8개 이벤트) 큐에서 이미 밀려났을 수 있어요. 그때는 큐에 남은 가장 이른 이벤트 시각을 반환해요. 폴링 빈도는 KbCheck와 같아서, 큐 오버플로로 가장 이른 타임스탬프를 잃어도 평균적으로는 더 정확하다고 원문은 말해요.

## 장치 선택과 단점
- 기본값은 첫 USB-HID 키보드 장치를 검사해요. 키보드가 여럿이면 `deviceNumber`로 다른 키보드를 고를 수 있고, 키패드·마우스 등 버튼이나 키가 있는 다른 HID 장치의 누름도 기다릴 수 있어요.
- deviceNumber에 -1을 넘겨도 모든 키보드가 감지되지는 않아요.

[역주] 원문은 이 문장이 "will NOT cause all keyboards to be detected"에서 마침표 없이 끊겨 있어요.

- 단점은 MATLAB이 Ctrl-C 인터럽트에 상대적으로 반응하지 않게 된다는 점이에요. 이 점에서는 KbQueueWait가 더 낫지만 사용법은 더 복잡해요.

## 같이 보기
KbQueueWait, KbCheck, KbWait, GetChar, CharAvail, KbDemo
