# Screen('glLoadIdentity') — OpenGL 변환 행렬을 단위 행렬로 초기화

> 📘 원문 번역본: [Screen('glLoadIdentity') — 원문 충실 번역](../../docs-full-ko/Screen/glLoadIdentity.md)

지정한 창 `windowPtr`의 현재 OpenGL 행렬에 누적된 변환을 지우고 기본 단위 행렬(identity matrix) 상태로 초기화합니다.

## 자주 쓰는 예시

```matlab
Screen('glPushMatrix', window);
Screen('glLoadIdentity', window);              % 현재 OpenGL 행렬을 단위 행렬로 초기화
Screen('glPopMatrix', window);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | OpenGL 행렬을 초기화할 대상 창 핸들 | 생략 불가 |

## 주의할 점

- 누적된 이동·회전·확대 변환을 일괄 초기화하므로, 이후 그리기에서 기존 행렬 상태를 되살려야 한다면 호출 전에 `Screen('glPushMatrix')`로 백업해 둡니다.
- OpenGL 행렬 변환의 세부 동작 원리는 OpenGL Red Book 1.0 Chapter 4를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-glLoadIdentity](https://psychtoolbox.org/docs/Screen-glLoadIdentity) · 확인: 2026-12-26 · 관련: [glPushMatrix](glPushMatrix.md), [glPopMatrix](glPopMatrix.md), [glTranslate](glTranslate.md), [glRotate](glRotate.md), [glScale](glScale.md)</sub>
