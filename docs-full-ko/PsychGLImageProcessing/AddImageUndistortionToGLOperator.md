# AddImageUndistortionToGLOperator — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AddImageUndistortionToGLOperator
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AddImageUndistortionToGLOperator — GLOperator에 기하학 왜곡 보정 추가](../../docs/PsychGLImageProcessing/AddImageUndistortionToGLOperator.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
AddImageUndistortionToGLOperator(gloperator, exampleImage, calibrationStructureOrFile [, showCalibOutput=0][, varargin])
```

지정한 이미징 파이프라인(imaging pipeline) 이미지 처리 연산자 `gloperator`에 기하학 왜곡 보정(geometric undistortion) 연산을 추가합니다.

- `gloperator`: 연산을 추가할 대상 연산자입니다.
- `exampleImage`: 이후 기하학적으로 왜곡을 보정하고(및 크기를 조절할) 입력 이미지들과 정확히 동일한 색 깊이(color depth)와 크기를 가진 텍스처(texture) 또는 오프스크린 창(offscreen window)의 핸들입니다. 생성된 연산자는 해당 크기의 입력 이미지에서만 올바르게 동작하도록 맞춰집니다.
- `calibrationStructureOrFile`: 예를 들어 `DisplayUndistortionBezier.m` 또는 `DisplayUndistortionBVL.m` 등으로 생성한 기하학 캘리브레이션(calibration) 파일의 파일 이름이거나, `CreateDisplayWarp()` 등으로 생성한 필요한 정보를 담은 구조체(`struct`)입니다.
- `showCalibOutput`: 선택적 플래그로, 0이 아닌 값으로 설정하면 이 루틴이 콘솔이나 figure 창에 일부 디버그 출력을 표시합니다.
- `varargin`: `CreateDisplayWarp()` 루틴에 선택적 인자로 전달될 선택적 매개변수를 포함할 수 있습니다(`help CreateDisplayWarp` 참고).

이 루틴은 동영상 파일, 비디오 캡처 등의 소스에서 얻은 기하학적으로 왜곡된 이미지가 텍스처나 오프스크린 창 형태로 주어졌을 때 사용할 수 있습니다. 해당 이미지들에 기하학 보정을 적용해 보정된 버전의 이미지를 반환하는 연산자를 정의할 수 있게 해줍니다.

### 일반적인 사용 방법 (A typical way of using this)

a) `DisplayUndistortionBezier.m` 또는 `DisplayUndistortionBVL.m` 같은 대화형 디스플레이 캘리브레이션 루틴을 사용해 "왜곡 보정 정의 파일(undistortion definition file)"을 생성하고 어딘가에 저장합니다.

b) 스크립트에서 해당 캘리브레이션 파일의 파일 이름과 왜곡을 보정할 입력 이미지와 동일한 크기·형식의 `exampleImage`를 전달하여 이 루틴을 호출해 적합한 `gloperator`를 생성합니다.

c) 코드에서 `Screen('TransformTexture')` 함수를 사용해 왜곡된 이미지에 연산자를 적용합니다. 예:

```matlab
correctedImage = Screen('TransformTexture', distortedImage, gloperator);
```

이 절차의 예시는 `ImageUndistortionDemo` 데모에서 확인할 수 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/AddImageUndistortionToGLOperator.m`
