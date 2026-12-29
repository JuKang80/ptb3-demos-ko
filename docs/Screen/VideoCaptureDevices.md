# Screen('VideoCaptureDevices') — 비디오 캡처 장치 목록 조회

> 📘 원문 번역본: [Screen('VideoCaptureDevices') — 원문 충실 번역](../../docs-full-ko/Screen/VideoCaptureDevices.md)

지정한 비디오 캡처 엔진(또는 시스템 기본 엔진)에서 사용할 수 있는 모든 비디오 캡처 장치를 구조체 배열 `devices`로 반환합니다.

## 자주 쓰는 예시

```matlab
devices = Screen('VideoCaptureDevices');                 % 기본 캡처 엔진의 장치 목록 조회
firstDeviceIndex = devices(1).DeviceIndex;               % 첫 번째 장치의 DeviceIndex 확인
grabber = Screen('OpenVideoCapture', window, firstDeviceIndex);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `engineId` | 장치를 열거할 비디오 캡처 엔진 ID | 시스템 기본 비디오 캡처 엔진 사용 |

## 주의할 점

- 감지된 비디오 캡처 장치가 없으면 빈 배열을 반환할 수 있으므로 `isempty(devices)`를 먼저 확인합니다.
- 반환 구조체의 세부 필드는 선택한 캡처 엔진마다 다르지만, `DeviceIndex` 필드는 공통으로 제공되며 `Screen('OpenVideoCapture')`의 `deviceIndex` 인자로 그대로 전달합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-VideoCaptureDevices](https://psychtoolbox.org/docs/Screen-VideoCaptureDevices) · 확인: 2026-12-25 · 관련: [OpenVideoCapture](OpenVideoCapture.md), [CloseVideoCapture](CloseVideoCapture.md), [StartVideoCapture](StartVideoCapture.md), [StopVideoCapture](StopVideoCapture.md), [GetCapturedImage](GetCapturedImage.md)</sub>
