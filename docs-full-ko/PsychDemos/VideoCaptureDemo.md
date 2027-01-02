# VideoCaptureDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/VideoCaptureDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [VideoCaptureDemo — 내장 비디오 캡처 엔진 기본 데모](../../docs/PsychDemos/VideoCaptureDemo.md)

---

##### > Psychtoolbox > PsychDemos

내장 비디오 캡처 엔진(video capture engine)의 간단한 사용법을 시연합니다.

```matlab
VideoCaptureDemo([fullscreen=0][, fullsize=0][, roi][, depth][, fps=realmax][,deviceId=0][, cameraname][, bpc=8])
```

`VideoCaptureDemo`는 컴퓨터에 연결되어 있고 지원되는 첫 번째 카메라(예: Apple Macintosh 컴퓨터의 내장 iSight)를 초기화한 뒤, 그 비디오 영상을 Psychtoolbox 윈도우에 표시합니다.

기본적으로 지정된 해상도에서 가능한 최대 캡처 속도를 요청하며, 캡처된 각 이미지의 타임코드(timecode)와 프레임 간격(interframe interval)을 디스플레이 왼쪽 상단 모서리에 표시합니다. `ESCape` 키를 누르면 데모가 종료됩니다.

`ImagingVideoCaptureDemo`, `VideoDelayloopMiniDemo` 및 기타 유용한 데모들도 함께 참고하십시오.

### 선택적 매개변수 (Optional parameters):

- `'fullscreen'`: 0이 아닌 값으로 설정하면 평소처럼 전체 화면 윈도우에 이미지를 표시하고, 그렇지 않으면 일반 GUI 윈도우를 사용합니다.
- `'fullsize'`: `1`로 설정하면 카메라 이미지를 전체 화면 해상도로 확대합니다. 즉 원본 종횡비(aspect ratio)를 유지하면서 디스플레이 영역을 최대한 채웁니다.
- `'roi'`: 표시할 카메라의 사각형 하위 영역(subregion)을 선택합니다. 기본적으로 가능하면 카메라의 전체 영역을 선택합니다. 일부 드라이버에는 버그가 있어 모든 설정에서 제대로 작동하지 않으므로 일부 카메라에서는 이 매개변수를 조정해야 할 수 있습니다.
- `'depth'`: 색상 채널 수입니다(`1` = 회색조, `3` = RGB, `4` = RGBA 등).
  Microsoft Surface Pro 6 태블릿 및 유사 기기용 팁: 내장 카메라는 `'depth'` 매개변수를 YUV-I420을 의미하는 값 `6`으로 명시적으로 지정해야만 작동합니다. 이는 2020년 12월 기준 Windows 10(20H2)에서 확인된 내장 카메라의 특이 사항으로 보입니다.
- `'fps'`: 목표 캡처 프레임률(framerate)입니다. 생략하면 지정된 해상도와 색 깊이에서 가능한 최대값을 사용합니다.
- `'deviceId'`: 비디오 캡처 장치의 장치 인덱스입니다. 기본값은 시스템 기본 장치입니다.
  Linux용 팁: 비표준 비디오 형식으로만 비디오를 전달하는 특수 카메라를 사용 중이고 Psychtoolbox가 이를 자동 처리하지 못해 `"source crop failed"`나 `"negotiation error"` 같은 GStreamer 오류로 중단되는 경우, `"clear all"` 또는 새로 시작한 뒤 다음 명령을 추가하여 문제를 우회할 수 있습니다:
  ```matlab
  setenv('GST_V4L2_USE_LIBV4L2','1');
  ```
  이렇게 하면 GStreamer나 Psychtoolbox가 아직 자동으로 처리하지 못하는 일부 비디오 형식을 변환할 수 있는 보조 라이브러리를 사용하게 됩니다. 어떤 경우든 향후 Psychtoolbox 버전에서 해당 카메라 모델이 자동으로 올바르게 처리될 수 있도록 Psychtoolbox 사용자 포럼에 문제를 보고해 주시기 바랍니다.
- `'cameraname'`: 비디오 캡처 장치 선택을 위한 이름 문자열입니다. `'deviceId'`가 음수일 때만, 그리고 특정 비디오 캡처 플러그인에서만 적용됩니다. 기본값은 없음입니다.
- `'bpc'`: 채널당 비트 수(bits per channel)로 지정하는 선택적 비트 깊이입니다. 기본값은 고전적인 `8` bpc이지만 일부 카메라는 최대 `16` bpc까지 지원합니다. `16` bpc를 설정하면 해당 카메라가 "HDR" 데이터를 제공하도록 강제 시도합니다. 보통 고급 FireWire 카메라와 `dc1394` 캡처 엔진에서 작동합니다. 일반 소비자용 카메라와 기본 GStreamer 캡처 엔진에서는 효과가 덜할 가능성이 큽니다. 작동하더라도 아마 Linux이거나 `camerabin1` 플러그인을 사용할 수 있도록 GStreamer를 소스에서 직접 빌드한 OSX에서만 가능할 것입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/VideoCaptureDemo.m`
