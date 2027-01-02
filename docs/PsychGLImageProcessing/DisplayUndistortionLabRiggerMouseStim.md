# DisplayUndistortionLabRiggerMouseStim — 마우스 평면 시각 자극용 기하학 보정 템플릿

> 📘 원문 번역본: [DisplayUndistortionLabRiggerMouseStim — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/DisplayUndistortionLabRiggerMouseStim.md)

단일 평면 모니터로 마우스 시각 자극을 제시할 때 필요한 시야 왜곡 보정 행렬을 LabRigger 방식으로 계산해 `DisplayUndistortionCSV` 호환 캘리브레이션 파일로 저장하는 템플릿 함수입니다.

## 자주 쓰는 예시

```matlab
% 템플릿 내 MouseStim() 파라미터를 실험 환경에 맞게 수정한 뒤 실행
scal = DisplayUndistortionLabRiggerMouseStim('mouse_calib.mat', screenid);
% 생성된 파일 빠른 확인
ImageUndistortionDemo('mouse_calib.mat', 'checkerboard');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `caliboutfilename` | 생성된 캘리브레이션 파일을 저장할 경로 | `PsychToolboxConfigDir('GeometryCalibration')` 자동 생성 파일명 |
| `screenid` | 기본 출력 파일명 생성에 사용할 대상 디스플레이 번호 | `0` |

반환값 `scal`은 내부 `MouseStim()` 서브함수가 생성한 사각형 메쉬 기반 캘리브레이션 구조체입니다.

## 주의할 점

- 완성된 범용 도구가 아니라 LabRigger 예제 코드를 이식한 출발점 템플릿입니다. 디스플레이 크기·거리 등 모든 기하 파라미터가 내부 `MouseStim()` 함수에 하드코딩되어 있으므로, 실제 사용 전에 반드시 코드를 읽고 자기 실험 장치에 맞게 수정해야 합니다.
- 생성된 파일은 `ImageUndistortionDemo(caliboutfilename, 'checkerboard')`로 빠르게 점검할 수 있으며, 실제 실험에서는 출력된 스니펫대로 `PsychImaging` 파이프라인에 연결해 실시간 적용합니다.

---
<sub>출처: [psychtoolbox.org/docs/DisplayUndistortionLabRiggerMouseStim](https://psychtoolbox.org/docs/DisplayUndistortionLabRiggerMouseStim) · 확인: 2026-12-26 · 관련: [DisplayUndistortionCSV](DisplayUndistortionCSV.md), [CreateDisplayWarp](CreateDisplayWarp.md), [ImageUndistortionDemo](../PsychDemos/ImageUndistortionDemo.md)</sub>
