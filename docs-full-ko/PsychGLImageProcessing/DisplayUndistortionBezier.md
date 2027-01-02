# DisplayUndistortionBezier — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DisplayUndistortionBezier
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DisplayUndistortionBezier — 베지에 곡면 기반 대화형 기하학 왜곡 보정](../../docs/PsychGLImageProcessing/DisplayUndistortionBezier.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
DisplayUndistortionBezier([caliboutfilename] [, xnum=2][, ynum=2][, subdivision=100][, imagename=default][, screenid=max][, stereomode=0][, winrect=[]][, calibinfilename][, refimagename])
```

왜곡된 디스플레이의 기하학 왜곡 보정(geometric undistortion)을 위한 기하학 디스플레이 캘리브레이션 절차입니다. PTB 이미징 파이프라인을 지원하는 그래픽 하드웨어가 필요합니다.

중요(IMPORTANT): 이 루틴은 사용하기 쉽지만 기능에 제한이 있습니다. UC Berkeley의 Banks Vision Lab에서 훨씬 더 강력하고 유연한 캘리브레이션 절차를 기여했습니다.

해당 루틴의 도움말과 정보는 `help DisplayUndistortionBVL`을 참고합니다.

비디오 프로젝터(video beamer)와 대부분의 CRT 디스플레이 등 많은 디스플레이 장치는 표시 과정에서 시각 자극에 일정량의 공간 왜곡(spatial distortion)을 일으킵니다. Psychtoolbox는 시각 자극의 왜곡을 대신 보정("undistort")해 줄 수 있습니다. 자극 제시 시점에 PTB는 디스플레이 장치가 일으키는 기하학 왜곡을 상쇄하거나 취소하도록 설계된 기하학 워핑 변환(geometric warping transformation)을 자극에 적용합니다. PTB의 워프 변환과 디스플레이의 왜곡 변환이 일치하면 디스플레이 장치에 자극이 왜곡 없이 표시됩니다.

### 이 기능이 동작하려면 PTB에 두 가지가 필요합니다 (For this to work, PTB needs two things)

1. PTB 이미징 파이프라인을 지원하는 최신 그래픽 하드웨어: 권장 사양은 Psychtoolbox Wiki를 참고합니다. 다만 Radeon 9500 이후의 모든 ATI 카드, GeForce-FX5200 이후의 모든 NVidia 카드, Intel-GMA 950 이후의 카드는 모두 동작할 수 있으며, 더 최신 카드일수록 성능이 더 높습니다.

2. 적용할 워프 변환을 정의하는 캘리브레이션 파일: 실험 스크립트 시작 시 이 파일을 `Screen`의 "워프 엔진(warp engine)"에 로드합니다.

이 루틴을 사용하면 대화형 절차를 통해 이러한 캘리브레이션 파일을 만들 수 있습니다. 일정한 워프 변환을 적용하고 그 결과를 디스플레이에 표시하며, 디스플레이의 왜곡이 깔끔하게 보정되어 요구에 맞을 때까지 변환을 변경하고 미세 조정할 수 있습니다. 그런 다음 해당 디스플레이에서 추후 사용할 수 있도록 캘리브레이션 파일을 저장합니다.

이름에서 알 수 있듯이 `DisplayUndistortionBezier`는 자극 이미지의 입력 픽셀 위치 `(x, y)`에서 디스플레이의 출력 위치 `(x', y')`로의 연속 매핑 `(x', y') = Beziersurface(x, y)`를 지원합니다. 이 매핑은 베지에 곡면(Bezier surface)으로 정의됩니다(수학적 성질에 대한 설명은 제12장 "Evaluators and NURBS" 또는 NURBS에 관한 다른 교재를 참고합니다).

베지에 곡면의 모양은 여러 개의 제어점(control points) 위치로 정의되며, 캘리브레이션 절차 중에 제어점을 이동해 곡면의 모양을 수정할 수 있습니다. 사용할 제어점 개수를 선택할 수 있습니다. 제어점이 많을수록(자유도가 클수록) 유연성이 높아지고 더 세밀하게 제어할 수 있지만, 캘리브레이션 작업은 더 번거로워집니다. 제어점 개수는 실험 스크립트 실행 시의 연산 시간에 영향을 주지 않습니다.

### 사용 방법 (How to use)

1. 기본 설정을 사용하지 않을 매개변수를 모두 지정해 스크립트를 시작합니다(모든 매개변수에는 기본값이 있습니다):

- `caliboutfilename`: 캘리브레이션 결과를 저장할 파일 이름입니다. 기본값은 현재 작업 디렉터리의 `'BezierCalibdata.mat'`입니다.
- `xnum` 및 `ynum`: 사용할 수평 및 수직 제어점의 개수입니다. 숫자가 클수록 더 세밀하고 유연하게 제어할 수 있지만 캘리브레이션 작업도 더 번거로워집니다. 제어점 개수는 자극 스크립트의 런타임 동작에 영향을 주지 않습니다. 단순한 사다리꼴(trapezoid) 보정이나 평행이동/회전에는 허용되는 최소 제어점 개수인 `xnum=2`, `ynum=2`로 충분하며 이것이 기본값입니다. 그 밖의 대부분 용도에는 3×3 제어점 격자(`xnum=3`, `ynum=3`)로 충분할 수 있습니다. 다만 상한 제한은 없습니다.
- `subdivision`: 베지에 곡면의 수직 및 수평 분할 수, 즉 격자 해상도입니다. 숫자가 클수록 정확도가 높아지지만 스크립트의 연산 오버헤드도 커집니다. 다만 최신 그래픽 하드웨어라면 적당한 크기의 메쉬를 처리하는 데 큰 문제가 없습니다. 기본값은 100×100 격자입니다.
- `imagename`: 메쉬 격자 대신 렌더링할 테스트 이미지의 파일 이름입니다. 기본값은 표준 `'konintjes'` 이미지입니다.
- `screenid`: 캘리브레이션 대상 디스플레이의 스크린 ID입니다. 기본값은 `max(Screen('Screens'))`입니다.
- `stereomode`: 캘리브레이션을 적용할 스테레오 모드입니다. 기본값은 `0`(모노 모드)입니다. `[6 1]`은 "스테레오 모드 6(애너글리프 스테레오)과 우안 뷰(`1`) 사용"을 의미합니다.
- `winrect`: 캘리브레이션 창의 크기입니다. 기본값은 전체 화면입니다.
- `calibinfilename`: 기본값은 없음입니다. 지정하면 처음부터 시작하지 않고 `'calibinfilename'` 파일에서 이전 캘리브레이션 결과를 불러옵니다. 점진적 캘리브레이션(incremental calibration)에 유용합니다.

2. 시작 후 스크립트는 캘리브레이션 이후의 표시 영역을 나타내는 격자를 화면에 표시합니다. 작업자는 피험자의 시점에서 이 격자가 디스플레이에 가능한 한 평평하고 직교하게 보이도록 격자를 미세 조정하고 이동하고 휘어야 합니다. 격자에는 일정 간격으로 녹색 제어점이 배치되어 있습니다. 이것이 이동할 수 있는 조정 가능 점이며, 이 제어점을 움직이면 마치 격자가 스프링으로 점들에 연결된 것처럼 캘리브레이션 격자가 매끄럽게 휘어집니다.

### 마우스 조작 (Mouse operation)

제어점을 선택하려면 마우스 포인터를 해당 제어점 근처로 이동한 뒤 마우스 버튼을 누릅니다. 선택된 제어점은 노란색으로 바뀌며, 현재 위치와 캘리브레이션되지 않은 디스플레이에서의 원래 위치를 노란색 선이 연결합니다.

마우스 버튼을 누른 상태로 마우스 포인터를 움직이면 제어점을 이동할 수 있습니다.

### 키보드 조작과 의미 (Keys and their meaning)

방향키(Cursor keys)로도 현재 선택된 제어점을 이동할 수 있으며, 일반 상태에서는 천천히, `Shift` 키를 누른 상태에서는 더 빠르게 이동합니다.

`space` 키를 누르면 격자 표시와 테스트 이미지 `'imagename'` 표시 사이를 전환합니다. 캘리브레이션을 테스트하는 좋은 방법은 전형적인 자극 중 하나의 스크린샷을 `'imagename'` 이미지 파일로 불러오는 것입니다.

`ESCape` 키를 누르면 캘리브레이션을 마치고 캘리브레이션 파일에 기록한 뒤 캘리브레이션 스크립트를 종료합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/DisplayUndistortionBezier.m`
