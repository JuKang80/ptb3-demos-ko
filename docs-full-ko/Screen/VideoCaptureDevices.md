# Screen('VideoCaptureDevices') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-VideoCaptureDevices
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('VideoCaptureDevices') — 비디오 캡처 장치 목록 조회](../../docs/Screen/VideoCaptureDevices.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
devices = Screen('VideoCaptureDevices' [, engineId]);
```

지정한 비디오 캡처 엔진 ID `'engineId'`(생략 시 기본 엔진)에서 사용할 수 있는 모든 비디오 장치를 나열합니다. 사용 가능한 장치마다 하나의 슬롯(slot)을 갖는 구조체 배열(struct array)을 반환합니다. 배열 내 각 구조체의 필드는 선택된 캡처 엔진에 따라 다르지만, `'DeviceIndex'` 필드는 공통으로 포함됩니다. 이 `'DeviceIndex'` 값은 해당 슬롯에 대응하는 비디오 장치를 선택하기 위해 `Screen('OpenVideoCapture', windowPtr, deviceIndex, ...);`의 `'deviceIndex'` 인자로 전달할 수 있는 핸들을 제공합니다.

감지된 비디오 캡처 장치가 없는 경우 이 함수는 빈 배열을 반환할 수 있습니다.

### 관련 항목 (See also)

[CloseVideoCapture](CloseVideoCapture.md), [StartVideoCapture](StartVideoCapture.md), [StopVideoCapture](StopVideoCapture.md), [GetCapturedImage](GetCapturedImage.md)
