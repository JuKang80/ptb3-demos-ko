# VideoCaptureDemo — 내장 비디오 캡처 엔진 사용 데모

- 원문: https://psychtoolbox.org/docs/VideoCaptureDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

내장 비디오 캡처 엔진의 간단한 사용법을 보여 줘요.

`VideoCaptureDemo([fullscreen=0][, fullsize=0][, roi][, depth][, fps=realmax][,deviceId=0][, cameraname][, bpc=8])`

컴퓨터에 연결된 지원 카메라 중 첫 번째(예: Apple Macintosh 컴퓨터의 내장 iSight)를 초기화한 뒤, 그 비디오 이미지를 Psychtoolbox 창에 보여 줘요.

기본값으로는 주어진 해상도에서 최대 캡처 속도를 요청하고, 캡처한 각 이미지의 타임코드와 프레임 간 간격을 디스플레이 왼쪽 위에 표시해요. ESCape 키를 누르면 데모가 끝나요.

같이 보기: ImagingVideoCaptureDemo, VideoDelayloopMiniDemo, 그 밖의 멋진 데모 몇 개

## 선택 파라미터

- `fullscreen`: 0이 아닌 값으로 설정하면 이미지를 평소대로 전체 화면 창에 표시하고, 그렇지 않으면 일반 GUI 창을 써요.
- `fullsize`: 1로 설정하면 카메라 이미지를 전체 화면 해상도로 확대해요. 즉 원래 종횡비를 유지하면서 디스플레이 영역을 최대한 채워요.
- `roi`: 표시할 카메라의 직사각형 부분 영역을 골라요. 기본값으로는 가능하면 카메라 전체 영역을 골라요. 일부 카메라는 드라이버에 버그가 있어 모든 설정에서 잘 동작하지 않으므로 이 파라미터를 조정해야 할 수 있어요.
- `depth`: 색상 채널 수예요. 1 = 그레이스케일, 3 = rgb, 4 = rgba 등.
  - Microsoft Surface Pro 6 태블릿과 비슷한 기종 팁: 내장 카메라는 `depth` 파라미터를 YUV-I420용 값 6으로 명시적으로 지정해야만 동작해요. 이는 2020년 12월 Windows-10(20H2) 기준 내장 카메라의 특이점으로 보여요.
- `fps`: 목표 캡처 프레임 속도예요. 생략하면 주어진 해상도와 색상 깊이에서 최대값이에요.
- `deviceId`: 비디오 캡처 장치의 장치 인덱스예요. 기본값은 시스템 기본값이에요.
  - Linux 팁: 비표준 비디오 형식으로만 비디오를 내보내는 특이한 카메라가 있고 Psychtoolbox가 이를 자동으로 처리하지 못하고 GStreamer 오류(예: "source crop failed", "negotiation error")와 함께 중단된다면, ("clear all"이나 새로 시작한 뒤) 다음 명령을 추가해 문제를 우회할 수 있어요: `setenv('GST_V4L2_USE_LIBV4L2','1');` 이는 GStreamer나 Psychtoolbox가 아직 자동으로 처리하지 못하는 일부 비디오 형식을 변환할 수 있는 헬퍼 라이브러리를 써요. 어쨌든 카메라 모델에 대한 적절한 자동 처리가 향후 Psychtoolbox 버전에 추가될 수 있도록 Psychtoolbox 사용자 포럼에 문제를 보고해 주세요.
- `cameraname`: 비디오 캡처 장치 선택용 이름 문자열이에요. `deviceId`가 음수일 때만, 그리고 특정 비디오 캡처 플러그인에서만 존중돼요. 기본값은 없음이에요.
- `bpc`: 채널당 비트 단위의 선택적 비트 깊이예요. 기본값은 고전적인 8 bpc이지만, 일부 카메라는 최대 16 bpc를 지원해요. 16 bpc로 설정하면 그런 카메라가 "HDR" 데이터를 내보내도록 강제하려 해요. 보통 고급 firewire 카메라와 dc1394 캡처 엔진에서 동작해요. 일반 소비자용 카메라와 기본 GStreamer 캡처 엔진에서는 결과가 그다지 좋지 않을 거예요. 동작하더라도 Linux나, 소스에서 빌드한 GStreamer가 있어 camerabin1 플러그인을 쓸 수 있는 OSX에서만 그럴 거예요.

파일 위치는 `Psychtoolbox/PsychDemos/VideoCaptureDemo.m`이에요.

[역주] 원문의 "e.g,", "cameras image", "explicitely", "This will use of a helper library", "ie."는 오타·문법 표기로 보여요. 호출 구문의 `[,deviceId=0]` 앞에는 공백이 없어요.
