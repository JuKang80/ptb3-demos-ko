# WaitTicks — 시스템 틱 단위 대기 (구버전 호환용)

> 📘 원문 번역본: [WaitTicks — 원문 충실 번역](../../docs-full-ko/PsychBasic/WaitTicks.md)

지정한 시스템 틱(system ticks) 수만큼 대기합니다. 정의상 1 틱은 `1/60.15`초(약 16.6 ms)이며, 현재 PTB-3에서는 사용 중단(deprecated) 대상이므로 대신 `WaitSecs`를 사용합니다.

## 자주 쓰는 예시

```matlab
% 구버전 호환 호출 형태 (신규 코드는 WaitSecs 사용 권장)
WaitTicks(60);                                  % 약 1초(60 / 60.15초) 대기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `wait` | 대기할 시스템 틱 수 (`1 틱 = 1/60.15초`) | 필수 |

## 주의할 점

- **신규 코드 비권장**: `"Ticks"` 계열 함수(`WaitTicks`, `GetTicks`)는 구식(deprecated)입니다. 모든 OS에서 더 정밀하고 일관되게 동작하는 `WaitSecs`와 `GetSecs`를 사용합니다.
- **Windows 틱 해석**: Windows 고유 시스템 틱(보통 1 ms)을 그대로 쓰지 않고, 구형 Mac 호환을 위해 `WaitSecs`를 이용해 1 틱을 `1/60.15`초로 환산해 대기합니다.
- 정밀 타이밍 구간에 들어가기 전에 MEX·M 함수를 미리 한 번 호출해 디스크 로드 지연(수백 밀리초)을 피하고 변수를 사전 할당합니다.

---
<sub>출처: [psychtoolbox.org/docs/WaitTicks](https://psychtoolbox.org/docs/WaitTicks) · 확인: 2026-12-26 · 관련: [WaitSecs](WaitSecs.md), [GetTicks](GetTicks.md), [GetSecs](GetSecs.md)</sub>
