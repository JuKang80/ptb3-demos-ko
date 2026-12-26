# VideoOfflineCaptureDemo — 메모리 캡처 후 텍스처 회수 데모

- 원문: https://psychtoolbox.org/docs/VideoOfflineCaptureDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

내장 GStreamer 비디오 캡처 엔진으로 먼저 메모리에 캡처한 뒤, 캡처가 끝난 뒤에 해당 비디오 텍스처를 회수하는 법을 보여 줘요.

`VideoOfflineCaptureDemo([fullscreen=0][, fullsize=0][, roi=[0 0 640 480]][,deviceId=0])`

[역주] 원문 호출 구문의 `[,deviceId=0]` 앞에는 공백이 없어요.

컴퓨터에 연결된 지원 카메라 중 첫 번째(예: Apple Macintosh 컴퓨터의 내장 iSight)를 초기화한 뒤, 키를 누를 때까지 그 카메라에서 메모리에 비디오를 기록해요. 그다음 이전에 기록한 모든 이미지를 가져와 표시하고 종료해요. 키보드에서 아무 키나 누르면 표시를 중단해요.

기본값으로는 지원되는 최대 프레임 속도를 요청하고, 캡처한 각 이미지의 타임코드와 프레임 간 간격을 디스플레이 왼쪽 위에 표시해요.

같이 보기: ImagingVideoCaptureDemo, VideoDelayloopMiniDemo, 그 밖의 멋진 데모 몇 개

## 선택 파라미터

- `fullscreen`: 0이 아닌 값으로 설정하면 이미지를 평소대로 전체 화면 창에 표시하고, 그렇지 않으면 일반 GUI 창을 써요.
- `fullsize`: 1로 설정하면 카메라 이미지를 전체 화면 해상도로 확대해요. 즉 원래 종횡비를 유지하면서 디스플레이 영역을 최대한 채워요.
- `roi`: 표시할 카메라의 직사각형 부분 영역을 골라요. 기본값으로는 `[0 0 640 480]` 직사각형, 즉 해상도 640 x 480 픽셀 카메라의 전체 영역을 골라요. 일부 카메라는 드라이버에 버그가 있어 모든 설정에서 잘 동작하지 않으므로 이 파라미터를 조정해야 할 수 있어요.
- `deviceId`: 비디오 캡처 장치의 장치 인덱스예요. 기본값은 시스템 기본값이에요.

파일 위치는 `Psychtoolbox/PsychDemos/VideoOfflineCaptureDemo.m`이에요.

[역주] 원문의 "cameras image", "full are of a camera"(full area)는 오타·표기로 보여요.
