# ImageUndistortionDemo — GPU 가속 이미지 기하 왜곡 보정 데모

> 📘 원문 번역본: [ImageUndistortionDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ImageUndistortionDemo.md)

기하 보정 파일을 불러와 GPU 가속으로 이미지의 기하 왜곡을 보정하는 기본 데모입니다. 보정된 이미지를 화면에 표시한 뒤 아무 키나 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
ImageUndistortionDemo('calibFile.mat');                 % 기본 토끼 이미지에 기하 왜곡 보정 적용
ImageUndistortionDemo('calibFile.mat', 'checkerboard'); % 체커보드 패턴으로 보정 결과 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `calibfilename` | 기하 왜곡 보정 파일 이름(`DisplayUndistortionBVL`, `DisplayUndistortionCSV`, `DisplayUndistortionBezier` 등으로 생성) | (필수) |
| `imagefilename` | 보정할 이미지 파일 이름(`'checkerboard'` 지정 시 체커보드 패턴 사용) | 표준 토끼 이미지 |

## 주의할 점

- `calibfilename`은 `PsychImaging`의 `'GeometryCorrection'` 태스크에서 사용하는 보정 파일과 동일한 형식입니다.
- 바로 실전에 쓰는 완성 도구라기보다 목적에 맞는 기하 보정 코드를 작성할 때 출발점으로 삼는 대략적인 템플릿 데모입니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/ImageUndistortionDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ImageUndistortionDemo](https://psychtoolbox.org/docs/ImageUndistortionDemo) · 확인: 2026-12-26 · 관련: [PsychImaging](../PsychImaging.md), [DisplayUndistortionBVL](../PsychGLImageProcessing/DisplayUndistortionBVL.md), [DisplayUndistortionCSV](../PsychGLImageProcessing/DisplayUndistortionCSV.md), [DisplayUndistortionBezier](../PsychGLImageProcessing/DisplayUndistortionBezier.md)</sub>
