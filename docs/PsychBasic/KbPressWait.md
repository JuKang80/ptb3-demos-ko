# KbPressWait — 키 눌림 기다리기 (뗌은 대기 안 함)

> 📘 원문 번역본: [KbPressWait — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbPressWait.md)

모든 키가 떼어진 뒤 참가자가 키를 한 번 누를 때까지 기다려 눌림 시각과 키보드 상태를 반환합니다. 키를 떼길 기다리지 않고 눌림 직후 바로 반환합니다.

## 자주 쓰는 예시

```matlab
maxWaitTime = GetSecs + 3.0;                    % 최대 3초 뒤 마감 시각 설정
[pressTime, keyCode, deltaSecs] = KbPressWait([], maxWaitTime);
reactionTime = pressTime - stimOnsetTime;       % 자극 제시 기준 반응시간 계산
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 입력을 기다릴 키보드 장치 번호 | 기본 키보드 장치 |
| `untilTime` | 대기를 중단할 마감 시각 (`GetSecs` 기준; 입력이 없어도 반환) | `inf` |
| 추가 선택 인자 | 내부 `KbWait` 호출로 전달되는 선택 인자 | 생략 |

반환값 `[secs, keyCode, deltaSecs]`는 `KbWait(deviceNumber, 2, ...)`와 동일하게 동작하는 편의 래퍼입니다.

## 주의할 점

- 참가자가 키를 계속 누르고 있어도 지연 없이 반응 직후 자극을 바꾸거나 화면을 비우고 싶을 때 사용합니다.
- 내부적으로 `KbWait`의 `forWhat = 2` 모드를 호출하므로 5ms 폴링 간격과 장치 선택 규칙은 `KbWait`와 같습니다.

---
<sub>출처: [psychtoolbox.org/docs/KbPressWait](https://psychtoolbox.org/docs/KbPressWait) · 확인: 2026-12-22 · 관련: [KbWait](KbWait.md), [KbReleaseWait](KbReleaseWait.md), [KbStrokeWait](KbStrokeWait.md), [KbCheck](KbCheck.md)</sub>
