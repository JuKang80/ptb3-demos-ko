# ErrorCatchDemo — try/catch 오류 복구·화면 정리 예제

> 📘 원문 번역본: [ErrorCatchDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ErrorCatchDemo.md)

실험 스크립트 실행 중 오류가 발생했을 때 `try`/`catch` 블록으로 열린 PTB 창과 화면 설정을 안전하게 복구하는 기본 패턴을 보여 주는 데모입니다. 의도적으로 `error('Oops!')`를 발생시킨 뒤 `catch` 블록에서 `sca`, 화면 설정 복원, `psychrethrow(psychlasterror)` 순으로 오류를 정리·재전달합니다.

## 자주 쓰는 예시

```matlab
ErrorCatchDemo;  % 창을 연 뒤 의도적 오류 발생 및 try/catch 정리 동작 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(없음)` | 입력 인자 없이 바로 실행 | — |

## 주의할 점

- 전체 화면 PTB 창이 열린 상태에서 예외가 나면 MATLAB 명령 창이 가려질 수 있으므로, 실제 실험 코드는 항상 `try`/`catch`로 감싸 `catch`에서 `sca`와 변경한 `Screen('Preference', ...)` 값을 복원해야 합니다.
- `catch` 블록 마지막에 `psychrethrow(psychlasterror)`를 호출하면 화면을 닫은 뒤 원래 오류 메시지와 스택 추적을 명령 창에 출력합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/ErrorCatchDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ErrorCatchDemo](https://psychtoolbox.org/docs/ErrorCatchDemo) · 확인: 2026-12-26 · 관련: [sca](../PsychOneliners/sca.md), [psychrethrow](../PsychBasic/psychrethrow.md), [psychlasterror](../PsychBasic/psychlasterror.md), [OpenWindow](../Screen/OpenWindow.md)</sub>
