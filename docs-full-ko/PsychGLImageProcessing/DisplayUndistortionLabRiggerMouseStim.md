# DisplayUndistortionLabRiggerMouseStim — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DisplayUndistortionLabRiggerMouseStim
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DisplayUndistortionLabRiggerMouseStim — 마우스 평면 시각 자극용 기하학 보정 템플릿](../../docs/PsychGLImageProcessing/DisplayUndistortionLabRiggerMouseStim.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
scal = DisplayUndistortionLabRiggerMouseStim(caliboutfilename[, screenid])
```

마우스용 고화질 TV(Hi-Def TV for mice) — Labrigger 제공.

주의(CAUTION): 이 루틴은 완성되고 다듬어진 루틴이 아니라, 실제 마우스용 TV 자극 제작자가 시작할 수 있도록 제공하는 템플릿입니다. 사용하기 전에 이 코드를 반드시 이해해야 합니다.

왜곡된 디스플레이의 왜곡을 보정하기 위한 기하학 디스플레이 캘리브레이션 절차입니다. PTB 이미징 파이프라인에 대한 기본 지원을 제공하는 그래픽 하드웨어가 필요합니다.

이 함수는 단일 평면 스크린으로 마우스에게 시각 자극을 제시하기 위한 LabRigger 샘플 코드를 통합하는 방법을 보여주는 예시이며, 필요한 왜곡 보정을 수행합니다. 자세한 설명과 세부 사항은 원래 코드와 방법이 소개된 다음 페이지를 참고합니다:

`http://labrigger.com/blog/2012/03/06/mouse-visual-stim/comment-page-1/`

이 코드는 빠르게 작성된 일회성 샘플 코드라는 점에 유의합니다. LabRigger의 코드를 거의 그대로 `MouseStim()` 하위 루틴에 복사·붙여넣기한 뒤, 그 출력 캘리브레이션 행렬을 Psychtoolbox의 `DisplayUndistortionCSV` 방식에서 사용할 수 있는 캘리브레이션 파일로 변환하여 실시간 시각 자극에 빠르고 즉각적으로 왜곡 보정을 적용할 수 있게 합니다. 모든 디스플레이 및 자극 설정 매개변수는 `MouseStim()` 안에 하드코딩되어 있습니다. 누군가 이 루틴을 정리하고 실제 자극 장치에서 테스트하는 것이 좋습니다. 성공적으로 개선했다면 향후 릴리스에 통합할 수 있도록 개선된 M-File을 PTB에 기여해 주시기 바랍니다.

### 동작 원리 및 사용법 일반 개요 (General boiler-plate description of working and use)

Psychtoolbox는 시각 자극의 왜곡을 대신 보정("undistort")해 줄 수 있습니다. 자극 제시 시점에 PTB는 디스플레이 장치가 일으키는 기하학 왜곡을 상쇄하거나 취소하도록 설계된 기하학 워핑 변환(geometric warping transformation)을 자극에 적용합니다. PTB의 워프 변환과 디스플레이의 내재적 왜곡 변환이 일치하면 디스플레이 장치에 자극이 왜곡 없이 표시됩니다.

이 기능이 동작하려면 PTB 이미징 파이프라인을 지원하는 구형이 아닌 그래픽 카드가 필요합니다. Radeon 9500 이후의 모든 ATI/AMD 카드, GeForce-FX5200 이후의 모든 NVidia 카드, Intel-GMA 950 이후의 카드는 모두 동작할 수 있으며, 더 최신 카드일수록 성능이 더 높습니다.

`DisplayUndistortionLabRiggerMouseStim`은 보정되지 않은 자극 이미지의 입력 픽셀 위치 `(x, y)`에서 디스플레이의 출력 위치 `(x', y')`로의 연속 매핑 `(x', y') = f(x, y)`를 정의합니다. 이 매핑은 `MouseStim()` 하위 함수에서 계산한 선형 사각형 메쉬(linear mesh of quadrilaterals)로 정의됩니다.

## 사용 방법 (How to use)

### 다음 매개변수를 지정해 함수를 실행합니다 (Execute the function with the following parameters)

- `caliboutfilename`: 캘리브레이션 결과를 저장할 파일 이름입니다. 이름을 지정하지 않으면 Psychtoolbox 구성 디렉터리의 `'GeometryCalibration'` 하위 폴더(경로: `PsychToolboxConfigDir('GeometryCalibration')`)에 저장됩니다. 파일 이름에는 캘리브레이션한 디스플레이의 `screenid`가 포함됩니다.
- `screenid`: 캘리브레이션 대상 디스플레이의 스크린 ID입니다. 선택적 매개변수로 기본값은 `0`이며, 출력 파일의 기본 파일 이름을 생성하는 용도로만 사용됩니다.

이 스크립트는 실험 스크립트에 복사해 붙여 넣을 수 있는 짧은 코드 스니펫을 출력하며, 이 코드는 캘리브레이션 결과 파일을 자동으로 불러와 적절한 왜곡 보정 연산을 적용합니다.

사용 예시는 `ImagingVideoCaptureDemo.m`에서 확인할 수 있습니다.

이 스크립트로 생성한 캘리브레이션을 빠르게 테스트하려면 `ImageUndistortionDemo(caliboutfilename, 'checkerboard')`를 호출합니다. 다만 실제 실험(production) 용도로는 `ImagingVideoCaptureDemo`나 이 함수가 출력하는 코드 스니펫에 나온 것처럼 `PsychImaging`을 통해 캘리브레이션을 사용하는 것이 좋습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/DisplayUndistortionLabRiggerMouseStim.m`
