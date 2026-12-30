# Screen('glPopMatrix') — 행렬 스택에서 OpenGL 행렬 복원

> 📘 원문 번역본: [Screen('glPopMatrix') — 원문 충실 번역](../../docs-full-ko/Screen/glPopMatrix.md)

지정한 창 `windowPtr`의 행렬 스택(matrix stack)에 보관해 둔 OpenGL 행렬을 꺼내 현재 행렬 상태로 복원합니다.

## 자주 쓰는 예시

```matlab
Screen('glPushMatrix', window);
Screen('glTranslate', window, centerX, centerY);
Screen('glRotate', window, 45);
Screen('glPopMatrix', window);                 % 직전 Push 시점의 행렬 상태로 복원
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | OpenGL 행렬 스택을 복원할 대상 창 핸들 | 생략 불가 |

## 주의할 점

- 반드시 앞서 호출한 `Screen('glPushMatrix')`와 짝을 맞춰 호출해 행렬 스택 균형을 유지합니다.
- OpenGL 행렬 스택 동작의 자세한 원리는 OpenGL Red Book 1.0 Chapter 4를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-glPopMatrix](https://psychtoolbox.org/docs/Screen-glPopMatrix) · 확인: 2026-12-26 · 관련: [glPushMatrix](glPushMatrix.md), [glLoadIdentity](glLoadIdentity.md), [glTranslate](glTranslate.md), [glRotate](glRotate.md), [glScale](glScale.md)</sub>
