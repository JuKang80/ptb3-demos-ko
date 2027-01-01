# AddImageUndistortionToGLOperator — GLOperator에 기하학 왜곡 보정 추가

> 📘 원문 번역본: [AddImageUndistortionToGLOperator — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/AddImageUndistortionToGLOperator.md)

기하학적으로 왜곡된 텍스처나 오프스크린 창 이미지를 보정할 수 있도록 `GLOperator`에 왜곡 보정 연산을 추가합니다.

## 자주 쓰는 예시

```matlab
glop = CreateGLOperator(win);
AddImageUndistortionToGLOperator(glop, sampleTex, 'calib_file.mat');
correctedTex = Screen('TransformTexture', distortedTex, glop);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `gloperator` | 왜곡 보정 연산을 추가할 `GLOperator` 핸들 | 생략 불가 |
| `exampleImage` | 보정 대상과 동일한 크기·색 깊이의 예제 텍스처 또는 오프스크린 창 핸들 | 생략 불가 |
| `calibrationStructureOrFile` | 캘리브레이션 파일 경로(`DisplayUndistortionBezier`·`DisplayUndistortionBVL` 출력) 또는 `CreateDisplayWarp` 호환 구조체 | 생략 불가 |
| `showCalibOutput` | `0`이 아니면 콘솔이나 MATLAB figure 창에 디버그 정보 출력 | `0` |
| `varargin` | 내부 `CreateDisplayWarp()` 호출에 그대로 전달할 선택 인자들 | 생략 가능 |

## 주의할 점

- 생성된 연산자는 `exampleImage`와 같은 크기의 입력 이미지에만 정확히 동작합니다.
- 일반적으로 ① `DisplayUndistortionBezier`·`DisplayUndistortionBVL`로 캘리브레이션 파일 생성 → ② 이 함수로 `gloperator` 구성 → ③ `Screen('TransformTexture', ...)`로 보정 적용 순서로 사용합니다.
- 전체 사용 예제는 [ImageUndistortionDemo](../PsychDemos/ImageUndistortionDemo.md)에서 확인할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/AddImageUndistortionToGLOperator](https://psychtoolbox.org/docs/AddImageUndistortionToGLOperator) · 확인: 2026-12-26 · 관련: [CreateDisplayWarp](CreateDisplayWarp.md), [CreateGLOperator](CreateGLOperator.md), [DisplayUndistortionBVL](DisplayUndistortionBVL.md), [ImageUndistortionDemo](../PsychDemos/ImageUndistortionDemo.md)</sub>
