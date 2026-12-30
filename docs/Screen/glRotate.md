# Screen('glRotate') — 지정 축을 중심으로 OpenGL 회전 변환

> 📘 원문 번역본: [Screen('glRotate') — 원문 충실 번역](../../docs-full-ko/Screen/glRotate.md)

지정한 창 `windowPtr`에서 상위 기준 좌표계를 기준으로 축 벡터 `(rx, ry, rz)` 둘레로 `angle`도(`degrees`)만큼 회전하는 OpenGL 변환을 적용합니다.

## 자주 쓰는 예시

```matlab
Screen('glPushMatrix', window);
Screen('glTranslate', window, centerX, centerY);
Screen('glRotate', window, 45);                 % 기본 Z축 (0, 0, 1) 기준으로 45도 회전
Screen('glPopMatrix', window);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 회전 변환을 적용할 대상 창 핸들 | 생략 불가 |
| `angle` | 회전 각도 (단위: 도, `degrees`) | 생략 불가 |
| `rx`, `ry`, `rz` | 회전축 벡터 `(rx, ry, rz)`의 X, Y, Z 성분 | `0`, `0`, `1` (Z축) |

## 주의할 점

- 회전축 인자를 생략하면 기본값 `(0, 0, 1)`(Z축)을 중심으로 회전합니다.
- 이후 그리기 명령에 회전 변환이 누적되지 않도록 호출 전후를 `Screen('glPushMatrix')`와 `Screen('glPopMatrix')`로 감싸 행렬 상태를 복원합니다(세부 원리는 OpenGL Red Book 1.0 Chapter 4 참고).

---
<sub>출처: [psychtoolbox.org/docs/Screen-glRotate](https://psychtoolbox.org/docs/Screen-glRotate) · 확인: 2026-12-26 · 관련: [glPushMatrix](glPushMatrix.md), [glPopMatrix](glPopMatrix.md), [glLoadIdentity](glLoadIdentity.md), [glTranslate](glTranslate.md), [glScale](glScale.md)</sub>
