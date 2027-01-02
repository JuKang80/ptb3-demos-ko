# Datapixx('DisableTouchpixx') — TOUCHPixx 터치 패널 비활성화

> 📘 원문 번역본: [Datapixx('DisableTouchpixx') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableTouchpixx.md)

VIEWPixx에 장착된 TOUCHPixx 터치 패널 하드웨어 하위 시스템을 비활성화하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisableTouchpixx');       % TOUCHPixx 터치 패널 비활성화
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableTouchpixx'`만 전달 | — |

## 주의할 점

- 터치 입력을 수집하는 실험이 끝난 뒤 `DisableTouchpixx`와 `RegWrRd`를 호출해 터치 하위 시스템을 정리합니다.
- 터치 패널 활성화 상태는 `GetTouchpixxStatus`로 확인할 수 있으며, 전체 예제는 `Touchpixx*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableTouchpixx](https://psychtoolbox.org/docs/Datapixx-DisableTouchpixx) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableTouchpixx')](Datapixx-EnableTouchpixx.md), [Datapixx('GetTouchpixxStatus')](Datapixx-GetTouchpixxStatus.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
