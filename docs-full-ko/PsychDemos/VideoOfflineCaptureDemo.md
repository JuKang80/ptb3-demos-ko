# VideoOfflineCaptureDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/VideoOfflineCaptureDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [VideoOfflineCaptureDemo — 메모리 캡처 후 Texture 회수 데모](../../docs/PsychDemos/VideoOfflineCaptureDemo.md)

---

##### > Psychtoolbox > PsychDemos

내장 GStreamer 비디오 캡처 엔진을 사용하여 먼저 메모리에 캡처한 뒤, 캡처가 끝난 후 해당 비디오 `Texture`를 회수하는 방법을 시연합니다.

```matlab
VideoOfflineCaptureDemo([fullscreen=0][, fullsize=0][, roi=[0 0 640 480]][,deviceId=0])
```

`VideoOfflineCaptureDemo`는 컴퓨터에 연결되어 지원되는 첫 번째 카메라(예: Apple Macintosh 컴퓨터의 내장 iSight)를 초기화한 뒤, 키를 누를 때까지 비디오를 메모리에 기록합니다. 그런 다음 이전에 기록된 모든 이미지를 가져와 화면에 표시한 뒤 종료합니다. 키보드의 아무 키나 누르면 표시를 중단합니다.

기본적으로 지원되는 최대 프레임률을 요청하며, 캡처된 각 이미지의 타임코드(timecode)와 프레임 간격(interframe interval)을 디스플레이 왼쪽 상단 모서리에 표시합니다.

`ImagingVideoCaptureDemo`, `VideoDelayloopMiniDemo` 및 기타 유용한 데모들도 함께 참고하십시오.

### 선택적 매개변수 (Optional parameters):

- `'fullscreen'`: 0이 아닌 값으로 설정하면 평소처럼 전체 화면 윈도우에 이미지를 표시하고, 그렇지 않으면 일반 GUI 윈도우를 사용합니다.
- `'fullsize'`: `1`로 설정하면 카메라 이미지를 전체 화면 해상도로 확대합니다. 즉 원본 종횡비(aspect ratio)를 유지하면서 디스플레이 영역을 최대한 채웁니다.
- `'roi'`: 표시할 카메라의 사각형 하위 영역(subregion)을 선택합니다. 기본적으로 `[0 0 640 480]` 사각형, 즉 640 x 480 픽셀 해상도 카메라의 전체 영역을 선택합니다. 일부 드라이버에는 버그가 있어 모든 설정에서 제대로 작동하지 않으므로 일부 카메라에서는 이 매개변수를 조정해야 할 수 있습니다.
- `'deviceId'`: 비디오 캡처 장치의 장치 인덱스입니다. 기본값은 시스템 기본 장치입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/VideoOfflineCaptureDemo.m`
