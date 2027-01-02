# VignetCalibration — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/VignetCalibration
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [VignetCalibration — 디스플레이 비네팅(주변부 휘도 감쇠) 보정 캘리브레이션](../../docs/PsychGLImageProcessing/VignetCalibration.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
s = VignetCalibration([filename] [, screenId])
```

왜곡된 디스플레이 휘도(luminance)를 보정(undistortion)하기 위한 비네팅 휘도 캘리브레이션(Vignetted Luminance calibration) 절차입니다.

이 코드는 파리 데카르트 대학교(Universite Paris Descartes) 지각심리학 연구실(Laboratoire Psychologie de la Perception)의 Jorrit S. Montijn이 작성했습니다.

이 함수를 사용하면 비네팅으로 인한 휘도 왜곡에 대한 캘리브레이션을 생성할 수 있습니다. 사용자는 휘도 비네팅의 가우시안(Gaussian) 근사 또는 지수(Exponential) 근사 중 하나를 선택할 수 있습니다. 사용자는 가로 및 세로 방향의 휘도 감쇠(fall-off) 위치와 기울기(steepness)를 독립적으로 변경할 수 있으며, 최소 휘도를 조정하는 것도 가능합니다.

캘리브레이션 절차가 완료되면 이득 행렬(gain matrix)과 기타 유용할 수 있는 매개변수 및 변수가 디스크에 저장되어 비네팅 보상(vignetting compensation) 프로그램에서 사용할 수 있습니다(사용 예시는 `'VignettingCorrectionDemo'`를 참고하십시오).

### 사용 방법 (How to use)

#### 파일 이름과 화면 번호를 지정하여 스크립트를 시작합니다 (Start the script, providing a filename and screennumber)

- `'filename'`: 캘리브레이션 결과를 저장할 파일 이름입니다. 지정하지 않으면 기본 이름이 사용됩니다. 기본 파일은 `PsychtoolboxConfigDir('ShadingCalibration')`가 반환하는 디렉터리에 저장됩니다.
- `'screenId'`: 캘리브레이션할 화면의 선택적 인덱스입니다. 화면이 하나만 연결되어 있다면 이 매개변수를 포함할 필요가 없습니다.

프로그램이 시작되면 필요한 이득 함수(gain function)의 가우시안 근사 또는 지수 근사가 화면에 표시됩니다. 화면이 대략 등휘도(isoluminant)로 보이도록 매개변수를 조정할 수 있습니다. 사람의 눈은 이러한 작업에 전혀 완벽하지 않으므로 광도계(photometer)를 사용하는 것이 권장됩니다.

#### 다음 키를 사용하여 명령을 내릴 수 있습니다 (You can use the following keys to issue commands)

- `Escape`: 저장하고 종료할 때 이 키를 사용합니다.
- `Tab`: 도움말 텍스트를 표시하거나 숨깁니다.
- `Space`: 조정할 매개변수를 변경합니다.
- `'<'` 및 `'>'`: 매개변수 조정 증분 크기를 변경할 때 이 키를 사용합니다.
- `Arrow Keys` (방향키): 매개변수를 조정합니다(선택된 매개변수에 따라 달라집니다):
  1. 휘도 / 함수 유형 (Luminance/Function type)
  2. 함수의 너비 / 기울기 (Width/Steepness of function)
  3. 중심 위치 (Position of centre)

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/VignetCalibration.m`
