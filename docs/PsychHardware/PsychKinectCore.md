# PsychKinectCore — Microsoft Kinect 저수준 MEX 드라이버

> 📘 원문 번역본: [PsychKinectCore — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychKinectCore.md)

Microsoft Kinect 장치를 제어하고 컬러·깊이(depth) 이미지를 캡처하기 위한 Psychtoolbox 저수준 MEX 드라이버입니다.

## 자주 쓰는 예시

```matlab
kinectPtr = PsychKinect('Open', 0);
[startTime, fps] = PsychKinect('Start', kinectPtr);
[result, cts] = PsychKinect('GrabFrame', kinectPtr);
[rawImg, width, height] = PsychKinect('GetImage', kinectPtr);
PsychKinect('ReleaseFrame', kinectPtr);
PsychKinect('Stop', kinectPtr);
PsychKinect('Close', kinectPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | `'Open'`, `'Close'`, `'SetAngle'`, `'Start'`, `'Stop'`, `'GetStatus'`, `'SetBaseCalibration'`, `'GrabFrame'`, `'ReleaseFrame'`, `'GetImage'`, `'GetDepthImage'` 중 하나 | 필수 |
| `kinectPtr` | `Open`으로 생성한 Kinect 장치 핸들(`Open` 제외 모든 하위 명령의 첫 인자) | `Open` 외 필수 |
| 추가 인자 | 선택한 하위 명령별 옵션(버퍼 수, 기울기 각도, 대기 모드, 출력 포맷 등) | 하위 명령별 상이 |

## 주의할 점

- OpenKinect의 `libfreenect`와 LGPL v2+ 라이선스의 `libusb-1.0`이 설치되어 있어야 합니다(`https://openkinect.org`, 설치·라이선스 안내는 `help InstallKinect`).
- `PsychKinectCore` 드라이버 자체는 MIT 라이선스(`help License.txt`)이며, 일반 실험 스크립트에서는 고수준 래퍼인 `PsychKinect`을 통해 호출하는 것이 표준입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychKinectCore](https://psychtoolbox.org/docs/PsychKinectCore) · 확인: 2026-12-26 · 관련: [PsychKinect](PsychKinect.md), [PsychKinectCore('Open')](PsychKinectCore-Open.md), [PsychKinectCore('Start')](PsychKinectCore-Start.md), [PsychKinectCore('GrabFrame')](PsychKinectCore-GrabFrame.md), [PsychKinectCore('Close')](PsychKinectCore-Close.md)</sub>
