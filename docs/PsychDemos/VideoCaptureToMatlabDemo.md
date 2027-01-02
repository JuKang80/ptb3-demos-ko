# VideoCaptureToMatlabDemo — 비디오를 MATLAB 행렬로 캡처하는 데모

> 📘 원문 번역본: [VideoCaptureToMatlabDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/VideoCaptureToMatlabDemo.md)

카메라 영상을 Psychtoolbox Texture 대신 원시 이미지 행렬(`rawImage`)로 직접 캡처해 MATLAB/Octave 표준 `figure` 창에 `imshow`로 표시하는 최소 데모입니다. 아무 키나 누르거나 600초가 지나면 종료합니다.

## 자주 쓰는 예시

```matlab
VideoCaptureToMatlabDemo;    % 자동 감지된 기본 비디오 장치에서 행렬로 캡처
VideoCaptureToMatlabDemo(0); % 0번 비디오 장치에서 원시 행렬 캡처 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 캡처할 비디오 장치 인덱스 | 자동 감지된 기본 비디오 장치 |

## 주의할 점

- Psychtoolbox 온스크린 창으로 Texture를 출력하지 않고 표준 MATLAB/Octave 이미지 행렬 형식으로 변환해 `imshow`로 표시하므로, 프레임 데이터를 직접 수치 분석할 때 참고하기 적합합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/VideoCaptureToMatlabDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/VideoCaptureToMatlabDemo](https://psychtoolbox.org/docs/VideoCaptureToMatlabDemo) · 확인: 2026-12-26 · 관련: [VideoCaptureDemo](VideoCaptureDemo.md), [OpenVideoCapture](../Screen/OpenVideoCapture.md)</sub>
