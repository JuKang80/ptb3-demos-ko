# Screen('WaitBlanking') — 모니터 화면 갱신 주기 대기 (구버전 호환용)

> 📘 원문 번역본: [Screen('WaitBlanking') — 원문 충실 번역](../../docs-full-ko/Screen/WaitBlanking.md)

지정한 온스크린 창 `windowPtr`에서 모니터 화면 갱신 주기(`waitFrames`)만큼 실행을 멈추고 대기한 뒤, 직전 대기 이후 경과한 프레임 수 `framesSinceLastWait`를 반환합니다.

## 자주 쓰는 예시

```matlab
Screen('Preference', 'EmulateOldPTB', 1);                % 구 OS-9 호환 모드 활성화
framesSinceLastWait = Screen('WaitBlanking', window);    % 다음 화면 갱신 1프레임 대기
framesSinceLastWait = Screen('WaitBlanking', window, 5); % 화면 갱신 5프레임 대기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 화면 갱신 주기를 대기할 대상 온스크린 창 핸들 | 생략 불가 |
| `waitFrames` | 대기할 모니터 화면 갱신 주기(프레임) 수 | `1` (다음 프레임 시작까지 대기) |

반환값 `framesSinceLastWait`는 직전에 `Screen('WaitBlanking')` 또는 `Screen('Flip')`이 반환된 시점부터 이번 호출까지 경과한 화면 갱신 주기 수입니다.

## 주의할 점

- 이 함수는 구 OS-9 Psychtoolbox 레거시 코드 호환 전용입니다. 새로 작성하는 모든 실험 코드에서는 훨씬 높은 타이밍 정확도와 OpenGL PTB-3 기능을 제공하는 `Screen('Flip')`을 사용합니다.
- 구 코드를 부득이하게 실행하려면 스크립트 최상단에 `Screen('Preference', 'EmulateOldPTB', 1)`을 설정해야 하지만, 이 모드는 PTB-3 신규 기능 대부분을 비활성화하고 중대한 버그가 있을 수 있으므로 각별히 주의합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-WaitBlanking](https://psychtoolbox.org/docs/Screen-WaitBlanking) · 확인: 2026-12-25 · 관련: [OpenWindow](OpenWindow.md), [Flip](Flip.md), [Preference](Preference.md)</sub>
