# DriftDemo3 — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DriftDemo3
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DriftDemo3 — 2의 거듭제곱 텍스처 스크롤링 최소 코드 격자 데모](../../docs/PsychDemos/DriftDemo3.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
function DriftDemo3([cyclespersecond=1][, p=32])
```

새로운 `Screen('DrawTexture')` 명령을 사용해 애니메이션 격자(animated grating)를 표시합니다. OpenGL-Psychtoolbox에서는 `Screen('DrawTexture')`가 기존의 `Screen('CopyWindow')`를 대체합니다. 이 데모는 60초가 지나거나 사용자가 키를 누르면 종료됩니다.

이 데모는 단 하나의 격자 텍스처만으로 최소한의 코드와 복잡도로 실시간 애니메이션 격자를 그리는 방법을 보여 줍니다. 다만 픽셀 단위의 격자 공간 주기(spatial period)가 패턴 전체 크기를 나머지 없이 나누어떨어져야 하며, 격자의 픽셀 크기는 반드시 2의 거듭제곱(예: 256, 512 또는 1024)이어야 한다는 제약이 있습니다. 더 복잡하지만 임의의 격자 크기와 마스킹된 격자까지 지원하는 범용적인 해결 방법은 `DriftDemo2`를 참고하십시오. 최신 그래픽 하드웨어에서만 동작하지만 매우 빠르고 효율적인 방법은 `DriftDemo4`를 참고하십시오.

정적인 사인 격자(sine grating)가 담긴 단일 텍스처를 생성합니다. 이 텍스처는 너비와 높이가 모두 2의 거듭제곱인 2의 거듭제곱 텍스처(power-of-two texture)입니다. 이러한 텍스처는 텍스처 이미지의 패턴이 각 방향으로 주기적으로 반복되며 무한히 뻗어 나가는 것처럼 특별한 스크롤링 모드(scrolling mode)로 그릴 수 있습니다.

이어지는 각 프레임에서 사인 텍스처의 크기와 같은 사각형 영역을 화면에 그립니다. `Screen('DrawTexture')` 명령의 이 영역(`srcRect`)을 매 프레임 이동시킵니다. 그래픽 하드웨어가 이 특수 텍스처를 각 방향으로 무한히 반복되는 것처럼 처리하므로, 움직이는 격자의 인상을 만들어 냅니다.

### 매개변수 (Parameters)

- `cyclespersecond`: 초당 주기 수(cycles per second) 단위의 격자 이동 속도입니다. (기본값: `1`)
- `p`: 픽셀 단위의 격자 공간 주기(spatial period)입니다. (기본값: `32`)

### `CopyWindow`와 `DrawTexture` 비교 (`CopyWindow` vs. `DrawTexture`)

OS 9용 Psychtoolbox에서는 시간이 중요한 모든 이미지 표시, 특히 애니메이션 자극의 동영상 프레임을 표시할 때 `Screen('CopyWindow')`를 사용했습니다. 반면 `Screen('DrawTexture')`는 모든 그래픽 요소를 표시하는 데 쓰는 함수가 아니라 MATLAB 행렬(matrix)을 표시하는 용도로만 사용해야 합니다. 선(lines), 사각형(rectangles), 타원(ovals)과 같은 다른 모든 그래픽 요소는 애니메이션 시작 전에 오프스크린 창(offscreen window)에 미리 렌더링하기보다 애니메이션 도중 화면 창(display window)에 직접 그리는 것을 권장합니다.

참고 항목(see also): `PsychDemos`, `MovieDemo`, `DriftDemo`, `DriftDemo2`

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DriftDemo3.m`
