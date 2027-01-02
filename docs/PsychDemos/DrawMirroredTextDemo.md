# DrawMirroredTextDemo — OpenGL 변환으로 거울상 텍스트 그리기 데모

> 📘 원문 번역본: [DrawMirroredTextDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/DrawMirroredTextDemo.md)

저수준 OpenGL 기하 변환(`glPushMatrix`, `glTranslate`, `glScale`, `glPopMatrix`)을 이용해 텍스트를 좌우 반전 또는 상하 반전 거울상으로 그리는 데모입니다. `Screen('TextBounds')`로 문자열 중심과 경계 상자를 구하고, 키를 누를 때마다 크기를 키우며 정상 텍스트와 거울상 텍스트를 함께 표시합니다.

## 자주 쓰는 예시

```matlab
DrawMirroredTextDemo;      % 좌우 반전(거울상) 텍스트 데모 실행
DrawMirroredTextDemo(1);   % 상하 반전(upsideDown=1) 텍스트 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `upsideDown` | 반전 방향 (`0`: 좌우 반전, `1`: 상하 반전) | `0` |

## 주의할 점

- 변환 절차는 `glPushMatrix`로 상태 저장 → `glTranslate`로 원점을 텍스트 중심(`centerX`, `centerY`)으로 이동 → `glScale`로 x축 또는 y축에 `-1` 배율 적용 → `glTranslate`로 원점 복귀 → `DrawText` → `glPopMatrix`로 복원 순서로 동작합니다.
- `glTranslate`, `glScale`, `glRotate` 같은 기하 변환은 텍스트뿐 아니라 이후 호출되는 모든 `Screen` 그리기 명령에 적용되므로, 반드시 `glPushMatrix`와 `glPopMatrix`로 변환 범위를 감싸야 합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/DrawMirroredTextDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DrawMirroredTextDemo](https://psychtoolbox.org/docs/DrawMirroredTextDemo) · 확인: 2026-12-26 · 관련: [DrawText](../Screen/DrawText.md), [TextBounds](../Screen/TextBounds.md), [glPushMatrix](../Screen/glPushMatrix.md), [glTranslate](../Screen/glTranslate.md), [glScale](../Screen/glScale.md), [glRotate](../Screen/glRotate.md), [glPopMatrix](../Screen/glPopMatrix.md)</sub>
