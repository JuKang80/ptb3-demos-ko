# KbReleaseWait — 모든 키가 떼어지길 기다리기

> 📘 원문 번역본: [KbReleaseWait — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbReleaseWait.md)

키보드의 모든 키가 떼어질 때까지 기다린 뒤 시각과 키보드 상태를 반환합니다. `untilTime`에 도달하면 키가 눌려 있더라도 즉시 반환합니다.

## 자주 쓰는 예시

```matlab
maxWaitTime = GetSecs + 2.0;                    % 최대 2초 마감 시각 설정
[releaseTime, keyCode, deltaSecs] = KbReleaseWait([], maxWaitTime);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 상태를 확인할 키보드 장치 번호 | 기본 키보드 장치 |
| `untilTime` | 대기를 종료할 마감 시각 (`GetSecs` 기준) | `inf` |
| 추가 선택 인자 | 내부 `KbWait` 호출로 전달되는 선택 인자 | 생략 |

반환값 `[secs, keyCode, deltaSecs]`는 `KbWait(deviceNumber, 1, ...)`와 동일하게 동작하는 편의 래퍼입니다.

## 주의할 점

- `KbCheck`·`KbWait`·`KbPressWait`로 반응을 수집한 뒤 다음 시행을 시작하기 전에 모든 키가 놓인 상태인지 확인할 때 사용합니다(대안으로 `KbStrokeWait` 사용 가능).
- 내부적으로 `KbWait`의 `forWhat = 1` 모드를 호출하므로 5ms 폴링 간격과 장치 선택 규칙은 `KbWait`와 같습니다.

---
<sub>출처: [psychtoolbox.org/docs/KbReleaseWait](https://psychtoolbox.org/docs/KbReleaseWait) · 확인: 2026-12-22 · 관련: [KbWait](KbWait.md), [KbPressWait](KbPressWait.md), [KbStrokeWait](KbStrokeWait.md), [KbCheck](KbCheck.md)</sub>
