# KbWait — 키가 눌릴 때까지 기다리기

- 원문: https://psychtoolbox.org/docs/KbWait
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[secs, keyCode, deltaSecs] = KbWait([deviceNumber][, forWhat=0][, untilTime=inf])
```

아무 키나 눌릴 때까지 기다리고, 원하면 그 시각(초)과 KbCheck와 같은 형식의 keyCode 벡터를 돌려줘요. 모든 키가 떼어지길 기다리거나 단일 키 입력 한 번을 기다리는 용도로도 쓸 수 있어요.

- `untilTime`을 주면 그 시각까지만 기다리고, 키보드에서 아무 일도 없었어도 반환해요. 기본값은 inf예요.
- `forWhat` 기본값 0은 키 눌림 대기예요. 1은 모든 키가 떼어지길 기다리고, 2는 먼저 모든 키가 떼어진 뒤 첫 키 눌림을 기다리는 단일 키 입력 대기예요. 3은 떼어짐 → 눌림 → 다시 떼어짐까지 기다린 뒤 눌림 시점의 [secs, keyCode]를 반환해요.

## 타이밍 주의
KbWait는 키보드를 주기적으로 확인하고, 변화가 없으면 다음 확인 전에 5밀리초를 쉬어요. 시스템 부하를 줄이기 위한 설계지만, 반응시간 측정에는 모든 측정에 최대 5밀리초의 불확실성이 더해지므로 맞지 않아요.

## 실무 메모
- KbWait가 항상 즉시 반환한다면 "stuck key" 문제일 수 있어요. DisableKeysForKbCheck와 RestrictKeysForKbCheck 문서를 보세요.
- GetChar·CharAvail은 문자 지향이고 느린 반면, KbCheck·KbWait는 키 눌림 지향이고 빨라요.
- 명령창에서 KbWait를 직접 실행하면 실행하려고 누른 Enter/Return 키를 감지해 즉시 반환해요. 테스트하려면 `WaitSecs(0.2); KbWait`처럼 하세요.
- macOS·Linux에서는 PsychHID를 써요. 기본 키보드는 운영체제별 휴리스틱으로 고르고, 키보드가 여럿이면 `deviceNumber`로 지정할 수 있어요. 의미는 KbCheck 문서를 보세요.

[역주] 원문에 "pressing it againg"이라는 오타가 있어요. again으로 읽어 번역했어요.
