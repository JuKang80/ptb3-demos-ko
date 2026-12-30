# Screen('glScale') — OpenGL 좌표계 크기 배율 변환

> 📘 원문 번역본: [Screen('glScale') — 원문 충실 번역](../../docs-full-ko/Screen/glScale.md)

지정한 창 `windowPtr`에서 상위 기준 좌표계를 기준으로 X·Y·Z축에 각각 `(sx, sy, sz)` 배율의 OpenGL 크기 변환을 적용합니다.

## 자주 쓰는 예시

```matlab
Screen('glPushMatrix', window);
Screen('glScale', window, 2, 2);                % X·Y축 방향으로 2배 확대
Screen('glPopMatrix', window);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 크기 변환을 적용할 대상 창 핸들 | 생략 불가 |
| `sx`, `sy` | X, Y축 크기 조절(scale) 배율 | 생략 불가 |
| `sz` | Z축 크기 조절(scale) 배율 | 생략 가능 |

## 주의할 점

- 이후 그리기 명령에 크기 변환이 누적되지 않도록 호출 전후를 `Screen('glPushMatrix')`와 `Screen('glPopMatrix')`로 감싸 원래 행렬 상태를 복원합니다.
- OpenGL 행렬 변환의 세부 원리는 OpenGL Red Book 1.0 Chapter 4를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-glScale](https://psychtoolbox.org/docs/Screen-glScale) · 확인: 2026-12-26 · 관련: [glPushMatrix](glPushMatrix.md), [glPopMatrix](glPopMatrix.md), [glLoadIdentity](glLoadIdentity.md), [glTranslate](glTranslate.md), [glRotate](glRotate.md)</sub>
