# PsychKinect — Microsoft Kinect 깊이 카메라 고수준 드라이버

> 📘 원문 번역본: [PsychKinect — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychKinect.md)

`PsychKinectCore` MEX 드라이버를 감싸 Microsoft Kinect의 컬러(640x480 RGB8, 최대 30fps) 및 깊이 센서 데이터를 3차원 점 구름·메시 객체(`kobject`)로 다루는 고수준 드라이버입니다.

## 자주 쓰는 예시

```matlab
PsychKinect('GrabFrame', kinectPtr);
kObj = PsychKinect('CreateObject', window, kinectPtr);
Screen('BeginOpenGL', window);
PsychKinect('DrawObject', window, kObj, 0);   % 0=점 구름, 1=텍스처 메시
Screen('EndOpenGL', window);
PsychKinect('DeleteObject', window, kObj);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | 고수준 명령(`'Shutdown'`, `'ApplyCalibrationFile'`, `'CreateObject'`, `'DeleteObject'`, `'DrawObject'`) 및 `PsychKinectCore` 하위 명령 전달 | 필수 |
| `window`, `kinect`, `kobject` | 대상 온스크린 창 핸들 / Kinect 핸들 / 3D 장면 구조체(`CreateObject`에 `oldkobject` 전달 시 재활용) | 명령별 필수 |
| `drawtype` (`DrawObject`) | 렌더링 방식(`0`=색상 점 구름, `1`=텍스처 3D 표면 메시) | `0` |

## 주의할 점

- OpenKinect의 `libfreenect`와 `libusb` 드라이버가 별도로 설치되어 있어야 하며(미설치 시 `Invalid MEX file` 오류; `help InstallKinect` 참고), Windows에서는 초기 Xbox 360 Kinect만 지원합니다.
- `CreateObject`와 `DeleteObject`는 2D 모드에서 실행해야 하므로 `Screen('BeginOpenGL')`~`Screen('EndOpenGL')` 바깥에서 호출하고, `DrawObject`는 반대로 3D OpenGL 구간 안에서 호출합니다.
- 기본 사용 예제는 `KinectDemo`와 `Kinect3DDemo`를 참고하며, 파일 위치는 `Psychtoolbox/PsychBasic/PsychKinect.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychKinect](https://psychtoolbox.org/docs/PsychKinect) · 확인: 2026-12-26 · 관련: [PsychKinectCore](PsychKinectCore.md), [PsychKinectCore('Open')](PsychKinectCore-Open.md), [PsychKinectCore('GrabFrame')](PsychKinectCore-GrabFrame.md), [PsychKinectCore('Close')](PsychKinectCore-Close.md)</sub>
