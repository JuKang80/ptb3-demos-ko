# VideoCaptureToMatlabDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/VideoCaptureToMatlabDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [VideoCaptureToMatlabDemo — 비디오를 MATLAB 행렬로 캡처하는 데모](../../docs/PsychDemos/VideoCaptureToMatlabDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
VideoCaptureToMatlabDemo([deviceIndex])
```

비디오 데이터를 캡처하여 MATLAB/Octave 행렬로 반환하는 방법을 보여 주는 최소 구성 데모입니다.

이 데모는 자동 감지되거나 선택적 `'deviceIndex'`로 지정된 비디오 장치에서 비디오 캡처를 시작합니다. 이미지를 텍스처(texture)로 요청하여 PTB 온스크린 윈도우에 표시하는 대신, 원시 데이터(raw data)를 `rawImage` 행렬로 요청합니다. `rawImage`를 표준 MATLAB/Octave 이미지 행렬 형식으로 변환한 뒤, 표준 figure 윈도우에 `imshow()`로 이미지를 표시합니다.

아무 키나 누르거나 600초를 기다리면 데모가 종료됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/VideoCaptureToMatlabDemo.m`
