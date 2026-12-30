# KbWait — 키가 눌릴 때까지 기다리기

> 📘 원문 번역본: [KbWait — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbWait.md)

키보드에서 키 눌림이나 키 뗌이 발생할 때까지 기다리고, 발생 시각(초)과 `KbCheck` 형식의 `keyCode` 벡터를 반환합니다.

## 자주 쓰는 예시

```matlab
maxWaitTime = GetSecs + 5.0;                    % 최대 5초 마감 시각 설정
[pressTime, keyCode, deltaSecs] = KbWait([], 2, maxWaitTime);
pressedKeyName = KbName(keyCode);               % 눌린 키 이름 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 입력을 기다릴 키보드 장치 번호 (macOS·Linux에서 `PsychHID`로 다중 키보드 지정) | 기본 키보드 장치 |
| `forWhat` | 대기 모드 (`0`: 키 눌림, `1`: 모든 키 뗌, `2`: 모든 키 뗌 → 키 눌림, `3`: 모든 키 뗌 → 키 눌림 → 모든 키 뗌 후 눌림 시점 반환) | `0` |
| `untilTime` | 대기를 중단할 마감 시각 (`GetSecs` 기준; 입력이 없어도 반환) | `inf` |

반환값 `[secs, keyCode, deltaSecs]`는 발생 시각(초), 256원소 논리 키코드 벡터, 폴링 시간 간격입니다.

## 주의할 점

- **반응시간 측정 부적합(5ms 오차)**: CPU 부하를 줄이기 위해 변화가 없을 때 매번 5밀리초씩 쉬며 폴링하므로 모든 측정에 최대 5ms의 불확실성이 더해집니다. 정밀한 반응시간 측정에는 `KbQueue*` 계열을 사용합니다.
- **즉시 반환(Stuck Key·Enter 잔여 입력)**: 항상 즉시 반환되면 눌림 고정(stuck key) 문제일 수 있으므로 `DisableKeysForKbCheck`·`RestrictKeysForKbCheck`로 해당 키를 제외합니다. 명령창에서 직접 테스트할 때는 실행용 Enter 키를 잡지 않도록 `WaitSecs(0.2); KbWait`처럼 짧은 지연을 둡니다.
- **`GetChar`와의 차이**: `GetChar`·`CharAvail`은 문자 지향이고 느린 반면, `KbWait`·`KbCheck`는 키 눌림 지향으로 빠르게 동작합니다.

---
<sub>출처: [psychtoolbox.org/docs/KbWait](https://psychtoolbox.org/docs/KbWait) · 확인: 2026-12-22 · 관련: [KbCheck](KbCheck.md), [KbPressWait](KbPressWait.md), [KbReleaseWait](KbReleaseWait.md), [KbStrokeWait](KbStrokeWait.md), [DisableKeysForKbCheck](DisableKeysForKbCheck.md), [RestrictKeysForKbCheck](RestrictKeysForKbCheck.md), [GetChar](GetChar.md), [CharAvail](CharAvail.md), [WaitSecs](WaitSecs.md)</sub>
