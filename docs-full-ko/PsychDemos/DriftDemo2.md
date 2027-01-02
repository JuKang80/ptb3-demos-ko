# DriftDemo2 — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DriftDemo2
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DriftDemo2 — 단일 텍스처와 알파 마스크로 이동 격자 그리기 데모](../../docs/PsychDemos/DriftDemo2.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
function DriftDemo2([angle=30][, cyclespersecond=1][, f=0.05][, drawmask=1][, gratingsize=400])
```

새로운 `Screen('DrawTexture')` 명령을 사용해 애니메이션 격자(animated grating)를 표시합니다. Psychtoolbox-3에서는 `Screen('DrawTexture')`가 기존의 `Screen('CopyWindow')`를 대체합니다. 이 데모는 약 20초가 지나거나 사용자가 키를 누르면 종료됩니다.

이 데모는 단 하나의 1차원 격자 텍스처(1-D grating texture)만으로 실시간 2차원 애니메이션 격자를 그리는 방법을 보여 줍니다. 정적인 코사인 격자(cosine grating)가 담긴 텍스처 하나를 생성한 뒤, 이어지는 각 프레임에서 텍스처의 사각형 부분 영역(rectangular subregion)만 화면에 그려 사실상 조리개(aperture)를 통해 텍스처를 보여 줍니다. 매 프레임마다 이 부분 영역(즉, 조리개)을 이동시켜 움직이는 격자처럼 보이게 합니다.

또한 이 데모는 가우시안 투명도 마스크(투명도 레이어가 있는 텍스처)로 격자를 마스킹하기 위해 알파 블렌딩(alpha-blending)을 사용하는 방법도 보여 줍니다. 마지막으로 회전 그리기(rotated drawing)와 새로운 `Flip` 명령으로 구 OS-9의 `WaitBlanking` 명령을 에뮬레이션하는 방법까지 함께 시연합니다.

### 선택 매개변수 (Optional parameters)

- `angle`: 수직 방향에 대한 격자의 각도입니다. (기본값: `30`)
- `cyclespersecond`: 초당 주기 수(cycles per second) 단위의 격자 이동 속도입니다. (기본값: `1`)
- `f`: 픽셀당 주기 수(cycles per pixel) 단위의 격자 공간 주파수입니다. (기본값: `0.05`)
- `drawmask`: `1`로 설정하면 격자 위에 가우시안 조리개(gaussian aperture)를 그립니다. (기본값: `1`)
- `gratingsize`: 화면 픽셀 단위로 표시되는 격자의 가시 크기입니다. (기본값: `400`)

### `CopyWindow`와 `DrawTexture` 비교 (`CopyWindow` vs. `DrawTexture`)

OS 9용 Psychtoolbox에서는 시간이 중요한 모든 이미지 표시, 특히 애니메이션 자극의 동영상 프레임을 표시할 때 `Screen('CopyWindow')`를 사용했습니다. 반면 `Screen('DrawTexture')`는 모든 그래픽 요소를 표시하는 데 쓰는 함수가 아니라 MATLAB 행렬(matrix)을 표시하는 용도로만 사용해야 합니다. 선(lines), 사각형(rectangles), 타원(ovals)과 같은 다른 모든 그래픽 요소는 애니메이션 시작 전에 오프스크린 창(offscreen window)에 미리 렌더링하기보다 애니메이션 도중 화면 창(display window)에 직접 그리는 것을 권장합니다.

참고 항목(see also): `PsychDemos`, `MovieDemo`

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DriftDemo2.m`
