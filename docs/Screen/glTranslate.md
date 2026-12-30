# Screen('glTranslate') — OpenGL 좌표계 평행 이동 변환

> 📘 원문 번역본: [Screen('glTranslate') — 원문 충실 번역](../../docs-full-ko/Screen/glTranslate.md)

지정한 창 `windowPtr`에서 상위 기준 좌표계를 기준으로 공간상 `(tx, ty, tz)`만큼 평행 이동하는 OpenGL 변환을 적용합니다.

## 자주 쓰는 예시

```matlab
Screen('glPushMatrix', window);
Screen('glTranslate', window, centerX, centerY); % 원점을 화면 중심으로 평행 이동
Screen('glPopMatrix', window);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 평행 이동 변환을 적용할 대상 창 핸들 | 생략 불가 |
| `tx`, `ty` | X, Y축 평행 이동량 | 생략 불가 |
| `tz` | Z축 평행 이동량 | 생략 가능 |

## 주의할 점

- 이후 그리기 명령에 이동 변환이 누적되지 않도록 호출 전후를 `Screen('glPushMatrix')`와 `Screen('glPopMatrix')`로 감싸 원래 행렬 상태를 복원합니다.
- OpenGL 행렬 변환의 세부 원리는 OpenGL Red Book 1.0 Chapter 4를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-glTranslate](https://psychtoolbox.org/docs/Screen-glTranslate) · 확인: 2026-12-26 · 관련: [glPushMatrix](glPushMatrix.md), [glPopMatrix](glPopMatrix.md), [glLoadIdentity](glLoadIdentity.md), [glRotate](glRotate.md), [glScale](glScale.md)</sub>
