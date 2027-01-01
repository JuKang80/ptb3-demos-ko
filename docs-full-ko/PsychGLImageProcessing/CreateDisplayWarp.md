# CreateDisplayWarp — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CreateDisplayWarp
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CreateDisplayWarp — 캘리브레이션 파일로 기하학 왜곡 보정 워프 구조체 생성](../../docs/PsychGLImageProcessing/CreateDisplayWarp.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
[warpstruct, filterMode] = CreateDisplayWarp(window, calibfilename [, showCalibOutput=0]);
```

기하학 디스플레이 왜곡 보정 매핑(Geometric display undistortion mapping)을 위한 도우미 루틴이며, 일반 PTB 스크립트 내부에서 직접 호출하는 용도가 아닙니다!

이 함수는 디스플레이 캘리브레이션 파일 `calibfilename`을 읽고, 그 안에 담긴 캘리브레이션 정보를 바탕으로 핸들 `window`를 가진 온스크린 창에 대한 "기하학 워프 함수(geometric warp function)"를 생성합니다. 생성된 워프 함수를 정의하는 구조체 `warpstruct`를 반환합니다. 이 `warpstruct`를 다음 Psychtoolbox 명령의 매개변수로 전달할 수도 있습니다:

```matlab
PsychImaging('AddTask', viewchannel, 'GeometryCorrection', warpstruct);
```

하지만 일반적으로 스크립트에서 이 루틴을 직접 호출하지는 않습니다. 파일 `calibfilename`의 캘리브레이션 정보를 바탕으로 실시간 기하학 보정을 수행하도록 PTB의 이미징 파이프라인을 설정하기 위해 아래 `PsychImaging()` 명령이 내부적으로 이 루틴을 호출합니다:

```matlab
PsychImaging('AddTask', viewchannel, 'GeometryCorrection', calibfilename);
```

예시: 스테레오(stereo) 구성의 왼쪽 시점 디스플레이 왜곡을 보정하기 위해 캘리브레이션 파일 `'mycalib.mat'`을 만들었다면, 다음 설정 코드를 통해 이 왜곡 보정 함수를 적용할 수 있습니다:

```matlab
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'LeftView', 'GeometryCorrection', 'mycalib.mat');
window = PsychImaging('OpenWindow', screenid);
```

이렇게 하면 `window = Screen('OpenWindow', screenid);`와 동일하게 온스크린 창이 열리며, `'mycalib.mat'`의 데이터를 기반으로 자동 왜곡 보정이 적용되도록 창이 구성됩니다.

Psychtoolbox는 실험 환경에 맞는 캘리브레이션 파일을 생성할 수 있도록 여러 대화형 설정 루틴을 제공합니다. 현재 제공되는 루틴은 다음과 같습니다:

- `DisplayUndistortionBVL.m` – 3차 다항식 곡면(3rd order polynomial surface) 기반 왜곡 보정입니다. 대부분의 경우에 권장되는 캘리브레이션 절차이며, 다양한 디스플레이 유형에서 실제 사용을 통해 검증되었습니다.

  `DisplayUndistortionBVL`과 함께 사용할 때 `GeometryCorrection`은 최대 세 개의 선택적 매개변수를 추가로 받을 수 있습니다:

  ```matlab
  PsychImaging('AddTask', 'LeftView', 'GeometryCorrection', 'mycalib.mat' [, debug=0][, xsampling=73][,ysampling=53][, replicate=[1,1]]);
  ```

  `xsampling`과 `ysampling`은 왜곡 보정에 사용하는 워프 메시(warpmesh)의 가로·세로 세분화(subdivision) 수를 지정합니다. 숫자가 클수록 더 정밀하게 근사하지만 그리기 시간이 늘어납니다. `replicate`는 메시를 가로 및 세로 방향으로 몇 번 복제할지 나타내는 벡터입니다. 기본값 `[1,1]` 이외의 값은 `ProPixx` 같은 특수 디스플레이 장치에서만 의미가 있습니다.

- `DisplayUndistortionBezier.m` – NURBS 곡면(Non-uniform rational bezier spline surface) 기반 왜곡 보정입니다. 간단한 절차입니다.
- `DisplayUndistortionHalfCylinder.m` – 반원통형(half-cylindrical) 투사면에 이미지를 투사하기 위한 왜곡 보정입니다.
- `DisplayUndistortionSphere.m` – 구형(spherical) 또는 반구형(half-spherical) 투사면에 이미지를 투사하기 위한 왜곡 보정입니다.
- `DisplayUndistortionCSV.m` – NVidia의 Warp API에서 사용하기 적합한 워프 메시 설명이 담긴 `.csv` 파일로부터 왜곡 보정 정보를 가져옵니다. 해당 NVidia 기술을 활용할 수 있는 호환 디스플레이 워핑을 생성합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/CreateDisplayWarp.m`
