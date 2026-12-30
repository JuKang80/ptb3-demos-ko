# Screen('glPushMatrix') — 현재 OpenGL 행렬을 스택에 백업

> 📘 원문 번역본: [Screen('glPushMatrix') — 원문 충실 번역](../../docs-full-ko/Screen/glPushMatrix.md)

지정한 창 `windowPtr`에서 현재 활성화된 OpenGL 행렬의 복사본을 나중에 복원할 수 있도록 행렬 스택(matrix stack)에 저장합니다.

## 자주 쓰는 예시

```matlab
Screen('glPushMatrix', window);                % 현재 OpenGL 행렬을 스택에 백업
Screen('glTranslate', window, centerX, centerY);
Screen('glPopMatrix', window);                 % 백업해 둔 행렬로 복원
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | OpenGL 행렬을 백업할 대상 창 핸들 | 생략 불가 |

## 주의할 점

- 행렬 백업 스택의 용량은 제한되어 있으며 일반적으로 최대 27개 슬롯을 넘지 않습니다.
- 스택 오버플로를 방지하려면 `Screen('glPushMatrix')`를 호출할 때마다 적절한 위치에서 대응하는 `Screen('glPopMatrix')`를 반드시 호출합니다(세부 원리는 OpenGL Red Book 1.0 Chapter 4 참고).

---
<sub>출처: [psychtoolbox.org/docs/Screen-glPushMatrix](https://psychtoolbox.org/docs/Screen-glPushMatrix) · 확인: 2026-12-26 · 관련: [glPopMatrix](glPopMatrix.md), [glLoadIdentity](glLoadIdentity.md), [glTranslate](glTranslate.md), [glRotate](glRotate.md), [glScale](glScale.md)</sub>
