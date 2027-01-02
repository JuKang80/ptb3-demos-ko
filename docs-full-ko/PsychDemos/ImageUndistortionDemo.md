# ImageUndistortionDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ImageUndistortionDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ImageUndistortionDemo — GPU 가속 이미지 기하 왜곡 보정 데모](../../docs/PsychDemos/ImageUndistortionDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
ImageUndistortionDemo(calibfilename [, imagefilename])
```

GPU 가속 기하학적 이미지 왜곡 보정(geometric undistortion of images)을 수행하는 방법을 보여 주는 매우 개략적인 데모입니다.

- `calibfilename`: `PsychImaging`의 `'GeometryCorrection'` 작업에서도 사용되는 보정 파일 이름입니다. 사용 가능한 보정 절차 중 하나(예: `DisplayUndistortionBVL`, `DisplayUndistortionCSV`, `DisplayUndistortionBezier` 등)로 생성합니다.
- `imagefilename`: 처리할 이미지 파일의 선택 이름입니다. 생략하면 기본 토끼 이미지(standard bunny image)가 사용됩니다. `'checkerboard'`로 설정하면 체커보드 패턴(checkerboard pattern)이 사용됩니다.

왜곡이 보정된 이미지가 표시된 뒤 아무 키나 누르면 데모가 종료됩니다.

이 데모는 바로 가져다 쓰는 완성형(plug & play) 솔루션이라기보다는 목적에 맞는 코드를 작성하기 시작할 때 참고할 템플릿에 가깝습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/ImageUndistortionDemo.m`
