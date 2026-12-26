# VideoCaptureToMatlabDemo — 비디오를 Matlab 행렬로 캡처하는 데모

- 원문: https://psychtoolbox.org/docs/VideoCaptureToMatlabDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

`VideoCaptureToMatlabDemo([deviceIndex])`

비디오 데이터를 캡처해 Matlab/Octave 행렬로 반환하는 방법을 보여 주는 최소주의 데모예요.

데모는 자동 감지되거나 선택 인자 `deviceIndex`로 지정한 비디오 장치에서 비디오 캡처를 시작해요. 이미지를 텍스처로 요청해 ptb 온스크린 창에 표시하는 대신, 이미지를 행렬 `rawImage` 안의 원시 데이터로 요청해요. `rawImage`를 표준 Matlab/Octave 이미지 행렬 형식으로 변환한 뒤, 표준 figure 창에서 이미지를 `imshow()`해요.

아무 키나 누르거나 600초 기다리면 데모가 끝나요.

파일 위치는 `Psychtoolbox/PsychDemos/VideoCaptureToMatlabDemo.m`이에요.

[역주] 원문의 "Minimalistic"과 소문자 "ptb"는 표기로 보여요.
