# KbStrokeWait — 단일 키 입력 한 번 기다리기

> 📘 원문 번역본: [KbStrokeWait — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbStrokeWait.md)

모든 키가 떼어진 뒤 참가자가 키를 한 번 눌렀다 떼는 동작 전체를 기다립니다. 키를 떼어 입력이 끝나면 키를 누른 시점의 시각과 키보드 상태를 반환합니다.

## 자주 쓰는 예시

```matlab
maxWaitTime = GetSecs + 10.0;                   % 최대 10초 마감 시각 설정
[pressTime, keyCode, deltaSecs] = KbStrokeWait([], maxWaitTime);
pressedKeyName = KbName(keyCode);               % 입력된 키 이름 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 입력을 기다릴 키보드 장치 번호 | 기본 키보드 장치 |
| `untilTime` | 대기를 종료할 마감 시각 (`GetSecs` 기준) | `inf` |
| 추가 선택 인자 | 내부 `KbWait` 호출로 전달되는 선택 인자 | 생략 |

반환값 `[secs, keyCode, deltaSecs]`는 키를 떼고 반환되더라도 **키를 누른 시점**의 타임스탬프와 키보드 상태를 담으며, `KbWait(deviceNumber, 3, ...)`와 동일하게 동작합니다.

## 주의할 점

- 단일 키 입력을 받거나 "다음 시행 블록 준비가 되면 아무 키나 누르세요" 같은 진행 확인을 받을 때 사용합니다.
- `KbWait(deviceNumber, 3, ...)`의 편의 래퍼이므로 5ms 폴링 간격 등 세부 동작과 제약은 `KbWait`와 같습니다.

---
<sub>출처: [psychtoolbox.org/docs/KbStrokeWait](https://psychtoolbox.org/docs/KbStrokeWait) · 확인: 2026-12-22 · 관련: [KbWait](KbWait.md), [KbPressWait](KbPressWait.md), [KbReleaseWait](KbReleaseWait.md), [KbCheck](KbCheck.md)</sub>
