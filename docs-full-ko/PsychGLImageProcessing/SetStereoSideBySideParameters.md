# SetStereoSideBySideParameters — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SetStereoSideBySideParameters
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SetStereoSideBySideParameters — 나란히(Side-by-Side) 스테레오 배치·배율 조정](../../docs/PsychGLImageProcessing/SetStereoSideBySideParameters.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

좌우 나란히(side-by-side) 스테레오 디스플레이 모드(모드 4 및 5)의 매개변수를 변경합니다.

```matlab
SetStereoSideBySideParameters(win [, leftOffset][, leftScale][, rightOffset][, rightScale][, shaders][, offsetUnit='windowsizes'])
```

좌우 나란히 스테레오 모드의 온스크린 창에서 `win = PsychImaging('OpenWindow', ...);` 호출 이후에 이 함수를 호출하면 스테레오 뷰 그리기 매개변수를 변경할 수 있습니다.

온스크린 창 핸들 `win`을 제외한 모든 매개변수는 선택적이며 합리적인 내장 기본값을 가집니다:

- `'leftOffset'`: 상대 좌표 기준 좌안 프레임버퍼의 좌측 상단 `[x, y]` 오프셋입니다. `[0, 0]`은 프레임버퍼의 좌측 상단, `[1, 0]`은 오른쪽으로 스테레오 창 너비 1배 위치, `[2, 0]`은 오른쪽으로 스테레오 창 너비 2배 위치 등을 의미합니다. 이는 선택적 매개변수 `'offsetUnit'`을 생략하거나 비워 두거나 `'windowsizes'`로 설정한 경우에 해당합니다. 그 외의 경우에는 `'offsetUnit'` 매개변수에 의해 `'leftOffset'`과 `'rightOffset'`의 단위가 선택됩니다.
- `'leftScale'`: 좌안 이미지 버퍼의 배율(scaling)입니다. 예를 들어 `[1, 1]`은 크기 변경 없음, `[0.75, 0.5]`는 원래 너비의 75%, 원래 높이의 50%로 축소함을 뜻합니다.
- `'rightOffset'`, `'rightScale'`: 우안 이미지에 대해 동일하게 적용됩니다.
- `'shaders'`: 기본 내장 좌우 나란히 합성(compositing) 셰이더를 대체할 새 셰이더 쌍의 GLSL 핸들을 담은 벡터입니다. `shaders(1)`은 좌안 뷰용, `shaders(2)`는 우안 뷰용입니다. 새 셰이더가 할당되면 기존 셰이더는 삭제됩니다.
- `'offsetUnit'`: `'leftOffset'`과 `'rightOffset'`을 지정하는 데 사용할 단위를 나타내는 문자열입니다. 생략하면 기본값은 `'windowsizes'`입니다. 현재 다음 값들이 지원됩니다:
  - `'windowsizes'`: `x` 또는 `y`의 1단위가 온스크린 창의 너비 1배 또는 높이 1배입니다(위의 `'leftOffset'` 설명과 동일합니다).
  - `'pixels'`: `x` 또는 `y`의 1단위가 1픽셀이므로 절대 픽셀 좌표로 오프셋을 지정할 수 있습니다. 이때의 픽셀은 보통 프레임버퍼 픽셀, 즉 Retina/HiDPI 스케일링이나 패널피터(panelfitter)가 적용된 이후의 픽셀이지만, `'GeometryCorrection'` 같은 다른 보정 작업이 이미징 기하 구조를 추가로 변경하는 경우 어떤 `'pixels'`를 의미하는지에 영향을 줄 수 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/SetStereoSideBySideParameters.m`
