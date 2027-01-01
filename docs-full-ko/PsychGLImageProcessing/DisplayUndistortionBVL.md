# DisplayUndistortionBVL — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DisplayUndistortionBVL
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DisplayUndistortionBVL — 3차 다항식 기반 권장 대화형 기하학 왜곡 보정](../../docs/PsychGLImageProcessing/DisplayUndistortionBVL.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
[scal] = DisplayUndistortionBVL([caliboutfilename][, screenid][, xnum=37][, ynum=27][, referenceImage=None][, stereomode=0])
[scal] = DisplayUndistortionBVL([caliboutfilename][, calibinfilename])
```

왜곡된 디스플레이의 왜곡을 보정하기 위한 기하학 디스플레이 캘리브레이션 절차(geometric display calibration procedure)입니다. PTB 이미징 파이프라인에 대한 기본 지원을 제공하는 그래픽 하드웨어가 필요합니다(아래 참고).

이 코드는 UC Berkeley의 Banks Vision Lab 구성원들이 기여했습니다. 내부 "BVL" 라이브러리의 일부로, 디스플레이 장치와 해플로스코프(haploscope) 등에 수년간 사용되어 왔으므로 버그가 적고 성숙한 코드입니다.

비디오 프로젝터(video beamer)나 대부분의 CRT 디스플레이 등 많은 디스플레이 장치는 표시 과정에서 시각 자극에 일정량의 공간 왜곡(spatial distortion)을 일으킵니다. Psychtoolbox는 시각 자극의 왜곡을 대신 보정("undistort")해 줄 수 있습니다. 자극 제시 시점에 PTB는 디스플레이 장치가 유발하는 기하학 왜곡을 상쇄하거나 취소하도록 설계된 기하학 워핑 변환(geometric warping transformation)을 자극에 적용합니다. PTB의 워프 변환과 디스플레이의 내재적 왜곡 변환이 일치하면 디스플레이 장치에 자극이 왜곡 없이 표시됩니다.

### 이 기능이 동작하려면 PTB에 두 가지가 필요합니다 (For this to work, PTB needs two things)

- PTB 이미징 파이프라인을 지원하는 최신 그래픽 하드웨어: 권장 사양은 Psychtoolbox Wiki를 참고합니다. 다만 Radeon 9500 이후의 모든 ATI 카드, GeForce-FX5200 이후의 모든 NVidia 카드, Intel-GMA 950 이후의 카드는 모두 동작할 수 있으며, 더 최신 카드일수록 성능이 더 높습니다.
- 적용할 워프 변환을 정의하는 캘리브레이션 파일: 실험 스크립트 시작 시 이 파일을 `Screen`의 "워프 엔진(warp engine)"에 로드합니다.

이 루틴을 사용하면 대화형 절차를 통해 이러한 캘리브레이션 파일을 만들 수 있습니다. 디스플레이의 왜곡이 깔끔하게 보정되어 요구에 맞을 때까지 변환을 변경하고 미세 조정한 뒤, 해당 디스플레이에서 추후 사용할 수 있도록 캘리브레이션 파일을 저장합니다.

`DisplayUndistortionBVL`은 보정되지 않은 자극 이미지의 입력 픽셀 위치 `(x, y)`에서 디스플레이의 출력 위치 `(x', y')`로의 연속 매핑 `(x', y') = f(x, y)`를 정의합니다. 이 매핑은 캘리브레이션 데이터에 피팅된 2차원 3차 다항식(3rd order, 2-dimensional polynomial)으로 정의됩니다.

### 사용 방법 (How to use)

- 기본 설정을 사용하지 않을 매개변수들을 지정해 스크립트를 시작합니다(모든 매개변수에는 합리적인 기본값이 있습니다):
  - `caliboutfilename`: 캘리브레이션 결과를 저장할 파일 이름입니다. 이름을 지정하지 않으면 Psychtoolbox 구성 디렉터리의 `'GeometryCalibration'` 하위 폴더(경로: `PsychToolboxConfigDir('GeometryCalibration')`)에 저장됩니다. 파일 이름에는 캘리브레이션한 디스플레이의 `screenid`와 해상도가 포함됩니다.
  - `calibinfilename`: 캘리브레이션의 템플릿이나 시작점으로 사용할 기존 캘리브레이션 파일의 선택적 경로와 파일 이름입니다(예: 이전 캘리브레이션 결과를 불러와 설정 작업을 줄이고자 할 때). `calibinfilename`을 지정하지 않거나 대신 `screenid` 및 기타 매개변수를 지정하면, 스크립트는 등간격 점들로 이루어진 기본 직교 캘리브레이션 격자(rectilinear calibration grid)에서 시작합니다.

### 다음 매개변수는 `calibinfilename`을 지정하지 않은 경우에만 의미가 있습니다 (These parameters only have meaning if no 'calibinfilename' was provided)

- `screenid`: 캘리브레이션 대상 디스플레이의 스크린 ID입니다. `calibinfilename`을 지정한 경우 해당 파일에 기록된 `screenid`가 사용됩니다. 그렇지 않으면 지정한 `screenid`가 사용됩니다. 이 매개변수를 생략하면 단일 디스플레이 환경에서는 해당 단일 스크린을 사용하고, 다중 디스플레이 환경에서는 PTB가 `screenid` 입력을 요청합니다.
- `xnum`, `ynum`: 사용할 수평 및 수직 캘리브레이션 점의 선택적 개수입니다. 이 개수는 자극 스크립트의 런타임 동작에는 영향을 주지 않으며, 오직 캘리브레이션 품질과 캘리브레이션에 걸리는 시간에만 영향을 줍니다. 기본 설정은 `xnum = 37`, `ynum = 27`입니다. `xnum`과 `ynum`은 홀수여야 하며, 짝수를 지정하면 다음 홀수로 올림됩니다.
- `referenceImage`: MATLAB/Octave의 `imread()` 명령이 지원하는 형식의 선택적 이미지 파일 이름입니다. 지정하면 파일 시스템에서 이미지를 불러와 캘리브레이션 격자의 배경(backdrop)으로 그립니다. 물리적 디스플레이가 아니라 기존 이미지 자체의 왜곡을 보정하려는 경우(예: `ImageUndistortionDemo` 루틴에 사용할 캘리브레이션 파일 생성)에 이 옵션을 사용할 수 있습니다.
- `stereomode`: 캘리브레이션 표시에 사용할 선택적 스테레오 모드입니다. 기본값은 `0`(단안/모노스코픽 표시)입니다.

- 스크립트가 시작되면 화면에 대체로 균일한 간격의 점들로 이루어진 격자가 표시됩니다. 디스플레이로 인한 왜곡 때문에 점들이 완벽한 격자에 정렬되어 보이지는 않습니다. 작업자는 피험자의 시점에서 디스플레이에 완벽한 직교 격자로 정렬되도록 이 점들을 미세 조정하고 이동해야 합니다.

  이를 수행하는 가장 좋은 방법은 가는 철사로 실제 물리적 직교 격자를 만들어 완벽한 격자의 "현실 세계(real world)" 기준물로 디스플레이에 부착하는 것입니다. 그런 다음 화면에 표시된 캘리브레이션 점들이 물리적 기준 격자의 가로·세로 철사 교차점과 정확히 일치하도록 이동합니다.

### 마우스 조작 (Mouse operation)

**전역 모드(global mode)**(화면 중앙에 십자선(hair-cross)이 보일 때)에서 마우스 버튼의 동작은 다음과 같습니다:

- `좌클릭` 또는 `l` 키: 로컬 모드(local mode)로 전환합니다.
- `가운데 클릭` 또는 `m` 키: 매개변수 조정의 단계 크기(stepsize)를 변경합니다.
- `우클릭` 또는 `r` 키: 조정할 매개변수 유형을 변경합니다.

전역 모드에서 조정할 수 있는 전역 매개변수는 다음과 같습니다:

- 전체 점 영역의 `Translation`(평행이동)
- 점 영역의 `Scale`(크기 조절)
- 점 영역의 `Shear`(전단 변형)
- `Trapezoid`(사다리꼴) 보정
- `Barrel and pincushion`(배럴 및 핀쿠션) 왜곡

**로컬 모드(local mode)**에서는 선택한 단일 점 또는 점 영역의 위치를 변경할 수 있습니다:

- `좌클릭` + 마우스 드래그: 마우스 커서에 가까운 단일 점을 선택하거나, 선택할 점 영역 주위에 경계 사각형(bounding rectangle)을 그립니다.
- `가운데 클릭` 또는 `m` 키: 점 이동의 단계 크기(stepsize)를 변경합니다.
- `우클릭` 또는 `r` 키: 점이 선택되어 있으면 선택을 해제하고, 선택된 점이 없으면 전역 모드(global mode)로 전환합니다.

### 키보드 조작과 의미 (Keys and their meaning)

- `l`, `m`, `r` 키는 각각 마우스 왼쪽·가운데·오른쪽 버튼과 동일한 기능을 합니다. 다만 3버튼 마우스를 사용하는 편이 훨씬 편리합니다.
- 방향키(Cursor arrow keys)는 선택한 점을 이동하거나 선택한 전역 매개변수를 변경합니다.
- `space` 키는 화면 내 온라인 도움말 텍스트 표시를 켜고 끕니다.

`ESC` 키를 누르면 캘리브레이션을 마치고 캘리브레이션 파일에 기록한 뒤 스크립트를 종료합니다. 모든 캘리브레이션 결과가 담긴 구조체 `scal`도 이 함수의 선택적 반환 인자로 반환됩니다.

이 스크립트는 실험 스크립트에 바로 복사해 붙여 넣을 수 있는 짧은 코드 스니펫도 출력하며, 이 코드는 캘리브레이션 결과 파일을 자동으로 불러와 적절한 왜곡 보정 연산을 적용합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/DisplayUndistortionBVL.m`
