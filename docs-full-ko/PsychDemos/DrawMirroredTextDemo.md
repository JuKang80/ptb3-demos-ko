# DrawMirroredTextDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DrawMirroredTextDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DrawMirroredTextDemo — OpenGL 변환으로 거울상 텍스트 그리기 데모](../../docs/PsychDemos/DrawMirroredTextDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
DrawMirroredTextDemo([upsideDown=0])
```

거울상(mirrored) 텍스트를 그리는 아주 간단한 예제입니다. 그려지는 객체에 기하 변환(geometric transformations)을 적용하기 위해 저수준 OpenGL API 함수를 사용하는 방법을 보여 줍니다.

텍스트 문자열을 정상 방향으로 한 번, 거울상으로 한 번 그립니다. 거울상 텍스트는 기본적으로 좌우 반전(`left<->right`)되며, 선택 플래그 `upsideDown`을 `1`로 설정하면 상하 반전(upside down)됩니다. 키를 누를 때마다 텍스트가 점점 더 큰 크기로 다시 그려지며, 몇 차례 다시 그린 뒤 데모가 종료됩니다.

이 데모는 또한 `Screen('TextBounds')`를 통해 텍스트 문자열의 경계를 알아내는 방법을 보여 주기 위해 텍스트 문자열 주위에 경계 상자(bounding box)를 함께 그립니다.

거울상 반전은 먼저 이후에 그려질 모든 도형과 텍스트 문자열에 적용되는 기하 변환을 정의한 뒤, `Screen('DrawText')`로 텍스트 문자열을 그려 해당 기하 변환이 적용되게 하고, 마지막으로 변환을 다시 "정상(normal)" 상태로 되돌리는 방식으로 구현됩니다.

### 작동 원리

1. `Screen('glPushMatrix');` 명령은 현재 변환 상태(기본 그리기 방식)의 "백업 복사본"을 만듭니다.
2. `Screen('glTranslate', w, xc, yc, 0);` 명령은 좌표계의 원점(보통 화면의 왼쪽 위 모서리에 위치)을 텍스트 문자열 위치의 기하학적 중심으로 평행 이동합니다. 중심 `[xc, yc]`는 `Screen('TextBounds')`로 텍스트 문자열의 경계 상자를 구한 뒤 그 상자의 중심을 계산하여 찾습니다.
3. `Screen('glScale', w, x, y, z);`는 이후에 그려지는 모든 객체를 x 방향(가로)으로 `x`배, y 방향(세로)으로 `y`배, z 방향(깊이)으로 `z`배 크기 조정(scale)합니다. 크기 조정은 현재 원점을 기준으로 이루어집니다. 2단계에서 원점을 텍스트 문자열의 중심으로 옮겼으므로 객체는 그 점을 중심으로 "크기 조정"됩니다. `-1`을 지정하면 가로 반전의 경우 x축 방향, 상하 반전의 경우 y축 방향이 반전됩니다. 절댓값이 1이 아닌 값을 사용하면 텍스트 전체가 확대되거나 축소됩니다.
4. `Screen('glTranslate', w, -xc, -yc, 0);` 명령은 좌표계의 원점을 다시 화면의 왼쪽 위 모서리로 되돌립니다. 이는 이후에 제공되는 모든 좌표가 통상적인 기준 좌표계에 대해 해석되도록 하기 위함입니다.

2, 3, 4단계는 내부적으로 하나의 수학적 변환, 즉 그려지는 모든 도형과 객체를 화면 위치 `[xc, yc]`(텍스트 문자열의 중심) 기준으로 반전하는 변환으로 합쳐집니다.

5. `Screen('DrawText')`로 텍스트 문자열을 그리면 반전이 적용됩니다.
6. `Screen('glPopMatrix')`로 전체 변환을 되돌려 1단계에서 만들어 둔 백업 복사본의 원래 "아무것도 하지 않는(do nothing)" 변환을 복원합니다. 따라서 이후의 모든 그리기는 반전의 영향을 받지 않으며, 두 번째 텍스트 사본과 경계 상자를 정상적으로 그릴 수 있습니다.

그려지는 객체와 도형을 이동, 크기 조정, 반전하는 스케일링 및 평행 이동 변환 외에도 축을 중심으로 회전시키는 `Screen('glRotate')` 변환도 있습니다.

이러한 변환은 텍스트 문자열뿐만 아니라 모든 그리기 명령에 적용됩니다!

참고 항목(see also): `PsychDemos`

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DrawMirroredTextDemo.m`
