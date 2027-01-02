# DrawSomeTextDemo — Screen('DrawText') 기본 텍스트 그리기 데모

> 📘 원문 번역본: [DrawSomeTextDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/DrawSomeTextDemo.md)

`Screen('DrawText')`로 화면에 간단한 안내 문구를 표시하고 아무 키나 누를 때까지 대기하는 기본 예제입니다. `try`/`catch` 블록과 `sca`로 오류 발생 시에도 화면을 안전하게 복구합니다.

## 자주 쓰는 예시

```matlab
DrawSomeTextDemo;  % 'Hello World!'와 종료 안내 문구를 화면에 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(없음)` | 입력 인자 없이 바로 실행하는 스크립트 | — |

## 주의할 점

- `Screen('DrawText')`로 파란색 `'Hello World!'`와 빨간색 `'Hit any key to exit.'`를 표시한 뒤 `KbWait`로 키 입력을 기다립니다.
- 자동 줄바꿈이나 정렬이 필요한 텍스트는 `DrawFormattedText` 기반 데모(`DrawFormattedTextDemo`)를 참고합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/DrawSomeTextDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DrawSomeTextDemo](https://psychtoolbox.org/docs/DrawSomeTextDemo) · 확인: 2026-12-26 · 관련: [DrawText](../Screen/DrawText.md), [DrawFormattedTextDemo](DrawFormattedTextDemo.md), [KbWait](../PsychBasic/KbWait.md)</sub>
