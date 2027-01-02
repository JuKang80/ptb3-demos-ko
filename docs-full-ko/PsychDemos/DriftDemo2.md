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

새로운 `Screen('DrawTexture')` 명령을 사용하여 애니메이션 격자(animated grating)를 표시합니다. Psychtoolbox 3에서는 `Screen('DrawTexture')`가 `Screen('CopyWindow')`를 대체합니다. 이 데모는 약 20초가 지나거나 사용자가 아무 키나 누르면 종료됩니다.

이 데모는 단 하나의 1차원 격자 텍스처(1-D grating texture)만을 사용하여 실시간으로 애니메이션 2차원 격자(2-D grating)를 그리는 방법을 설명합니다. 정적 코사인 격자(static cosine grating)가 담긴 텍스처 하나를 생성합니다. 이어지는 각 프레임에서는 텍스처의 직사각형 하위 영역(subregion)만을 화면에 그리며, 기본적으로 조리개(aperture)를 통해 텍스처를 보여 주는 방식입니다. 이 하위 영역(즉, 조리개)이 매 프레임마다 이동하므로 움직이는 격자라는 인상을 만들어 냅니다.

이 데모는 또한 가우시안 투명도 마스크(gaussian transparency mask, 투명도 레이어가 있는 텍스처)로 격자를 마스킹하기 위해 Alpha 블렌딩(alpha-blending)을 사용하는 방법도 보여 줍니다.

마지막으로, 회전된 그리기(rotated drawing)와 함께 구 OS-9의 `'WaitBlanking'` 명령을 새로운 `'Flip'` 명령으로 에뮬레이션하는 방법을 시연합니다.

### 선택 매개변수 (Optional parameters)

- `angle`: 수직 방향에 대한 격자의 각도입니다.
- `cyclespersecond`: 초당 주기(cycles per second) 단위의 격자 속도입니다.
- `f`: 픽셀당 주기(cycles per pixel) 단위의 격자 공간 주파수입니다.
- `drawmask`: `1`로 설정하면 격자 위에 가우시안 조리개(gaussian aperture)를 그립니다.
- `gratingsize`: 화면 픽셀 단위의 격자 가시 크기입니다.

### `CopyWindow` 대 `DrawTexture` (`CopyWindow` vs. `DrawTexture`)

OS 9 Psychtoolbox에서는 시간에 민감한 모든 이미지 표시, 특히 애니메이션 자극의 동영상 프레임 표시에 `Screen('CopyWindow')`를 사용했습니다. 반면 `Screen('DrawTexture')`는 모든 그래픽 요소를 표시하는 데 사용해서는 안 되며, MATLAB 행렬을 표시할 때만 사용해야 합니다. 선, 사각형, 타원과 같은 다른 모든 그래픽 요소는 애니메이션 전에 오프스크린 윈도우에 미리 렌더링하기보다는, 애니메이션 중에 디스플레이 윈도우에 직접 그리는 것을 권장합니다.

참고 항목(see also): `PsychDemos`, `MovieDemo`

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DriftDemo2.m`
