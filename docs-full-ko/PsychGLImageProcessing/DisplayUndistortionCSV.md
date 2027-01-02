# DisplayUndistortionCSV — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DisplayUndistortionCSV
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DisplayUndistortionCSV — NVidia Warp API 호환 CSV 워프 메쉬 가져오기](../../docs/PsychGLImageProcessing/DisplayUndistortionCSV.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
scal = DisplayUndistortionCSV(calibinfilename [, caliboutfilename][, screenid])
```

왜곡된 디스플레이의 왜곡을 보정하기 위한 기하학 디스플레이 캘리브레이션 절차입니다. PTB 이미징 파이프라인에 대한 기본 지원을 제공하는 그래픽 하드웨어가 필요합니다(아래 참고).

비디오 프로젝터(video beamer)와 대부분의 CRT 디스플레이 등 많은 디스플레이 장치는 표시 과정에서 시각 자극에 일정량의 공간 왜곡(spatial distortion)을 일으킵니다. 곡면 스크린에 비디오를 투사하면 특히 큰 왜곡이 발생합니다.

Psychtoolbox는 시각 자극의 왜곡을 대신 보정("undistort")해 줄 수 있습니다. 자극 제시 시점에 PTB는 디스플레이 장치가 일으키는 기하학 왜곡을 상쇄하거나 취소하도록 설계된 기하학 워핑 변환(geometric warping transformation)을 자극에 적용합니다. PTB의 워프 변환과 디스플레이의 내재적 왜곡 변환이 일치하면 디스플레이 장치에 자극이 왜곡 없이 표시됩니다.

### 이 기능이 동작하려면 PTB에 두 가지가 필요합니다 (For this to work, PTB needs two things)

1. PTB 이미징 파이프라인을 지원하는 최신 그래픽 하드웨어: 권장 사양은 Psychtoolbox Wiki를 참고합니다. 다만 Radeon 9500 이후의 모든 ATI 카드, GeForce-FX5200 이후의 모든 NVidia 카드, Intel-GMA 950 이후의 카드는 모두 동작할 수 있으며, 더 최신 카드일수록 성능이 더 높습니다.

2. 적용할 워프 변환을 정의하는 캘리브레이션 파일: 실험 스크립트 시작 시 이 파일을 `Screen`의 "워프 엔진(warp engine)"에 로드하면 `Screen()`이 출력 전에 각 자극 이미지에 해당 워핑을 자동으로 적용합니다.

`DisplayUndistortionCSV`는 보정되지 않은 자극 이미지의 입력 픽셀 위치 `(x, y)`에서 디스플레이의 출력 위치 `(x', y')`로의 연속 매핑 `(x', y') = f(x, y)`를 정의합니다. 이 매핑은 지정한 입력 파일에서 읽은 선형 사각형 메쉬(linear mesh of quadrilaterals)로 정의됩니다. 파일 형식은 Windows 7 이상에서 일부 고급 Quadro GPU용 NVidia 독점 그래픽 드라이버의 Warp-API와 호환됩니다.

## 사용 방법 (How to use)

### 다음 매개변수를 지정해 함수를 실행합니다 (Execute the function with the following parameters)

- `calibinfilename`: 기존 캘리브레이션 파일의 경로와 파일 이름입니다. 이 파일은 데이터 열의 의미를 설명하는 1줄 헤더와 그 뒤에 이어지는 최소 4줄의 수치 캘리브레이션 데이터로 이루어진 ASCII 파일이어야 합니다. 각 줄은 세미콜론 `;`으로 구분된 6개 열로 구성된 데이터 행 하나를 정의합니다. 각 행의 열 의미는 `vx;vy;tx;ty;c;r`입니다:
  - `vx` = 출력 메쉬 정점의 x 위치
  - `vy` = 출력 메쉬 정점의 y 위치
  - `tx` = 입력 프레임버퍼의 대응하는 x 위치
  - `ty` = 입력 프레임버퍼의 대응하는 y 위치
  - `c`  = 정점의 열(column) 인덱스
  - `r`  = 정점의 행(row) 인덱스

  각 행은 서로 연결된 사각형(`GL_QUADS`) 메쉬의 정점 하나를 기술합니다. 메쉬는 기본적으로 직교 격자이며, 그 "격자선" 교차점이 정점의 위치입니다. 이 교차점들을 이동해 메쉬를 변형함으로써 실제 워프 메쉬를 구성합니다.

  입력 프레임버퍼의 위치 `(tx, ty)`에 있는 픽셀 색상 값은 워핑된 출력 프레임버퍼의 위치 `(vx, vy)`로 투영됩니다. 사각형(quad)은 모서리를 정의하는 4개의 정점으로 구성됩니다. 사각형 내부의 픽셀 샘플링과 출력 위치는 매끄러운 워프 격자를 얻기 위해 쌍선형 보간(bilinearly interpolated)됩니다. 캘리브레이션 좌표계의 원점은 프레임버퍼/화면의 왼쪽 상단 모서리 `(0, 0)`이며, x축은 오른쪽, y축은 아래쪽을 향합니다. 모든 좌표는 단위 정사각형 화면으로 정규화됩니다. `0.0`~`1.0` 범위는 화면 너비 또는 높이에 매핑되며(`0.0` = 왼쪽 또는 위쪽, `1.0` = 오른쪽 또는 아래쪽), 특정 디스플레이의 실제 해상도에 맞춰 다시 스케일링됩니다. `0`~`1` 범위를 벗어나는 값도 허용되며, 해당하는 메쉬 위치는 워핑 과정에서 화면 모서리에 클리핑(clipped)됩니다.

  여기서 설명하는 파일 형식은 Windows 7 이상에서 일부 고급 Quadro 그래픽 카드용 NVidia 바이너리 그래픽 드라이버에 구현된 NVidia Warp-API가 기대하는 형식입니다. 따라서 동일한 파일을 NVidia 독점 왜곡 보정과 Psychtoolbox 양쪽 모두에 재사용할 수 있습니다.

- `caliboutfilename`: 캘리브레이션 결과를 저장할 파일 이름입니다. 이름을 지정하지 않으면 Psychtoolbox 구성 디렉터리의 `'GeometryCalibration'` 하위 폴더(경로: `PsychToolboxConfigDir('GeometryCalibration')`)에 저장됩니다. 파일 이름에는 캘리브레이션한 디스플레이의 `screenid`가 포함됩니다.

- `screenid`: 캘리브레이션 대상 디스플레이의 스크린 ID입니다. 선택적 매개변수로 기본값은 `0`이며, 출력 파일의 기본 파일 이름을 생성하는 용도로만 사용됩니다.

이 스크립트는 실험 스크립트에 복사해 붙여 넣을 수 있는 짧은 코드 스니펫을 출력하며, 이 코드는 캘리브레이션 결과 파일을 자동으로 불러와 적절한 왜곡 보정 연산을 적용합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/DisplayUndistortionCSV.m`
