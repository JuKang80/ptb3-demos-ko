# PsychKinectCore('ReleaseFrame') — 현재 프레임을 버퍼 큐로 반환

> 📘 원문 번역본: [PsychKinectCore('ReleaseFrame') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychKinectCore-ReleaseFrame.md)

`GrabFrame`으로 꺼낸 현재 Kinect 프레임의 점유를 끝내고 내부 버퍼 큐로 되돌려 해제합니다.

## 자주 쓰는 예시

```matlab
[result, cts, age] = PsychKinect('GrabFrame', kinectPtr);
[rawImg, width, height] = PsychKinect('GetImage', kinectPtr);
PsychKinect('ReleaseFrame', kinectPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `kinectPtr` | `PsychKinect('Open')`으로 얻은 Kinect 장치 핸들 | 필수 |

## 주의할 점

- `GetImage`·`GetDepthImage` 등으로 프레임 데이터를 읽은 뒤에는 반드시 `ReleaseFrame`을 호출해 버퍼 고갈을 방지합니다.
- 대부분의 스크립트에서는 `PsychKinectCore` 대신 고수준 래퍼인 `PsychKinect('ReleaseFrame', kinectPtr)` 형식으로 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychKinectCore-ReleaseFrame](https://psychtoolbox.org/docs/PsychKinectCore-ReleaseFrame) · 확인: 2026-12-26 · 관련: [PsychKinect](PsychKinect.md), [PsychKinectCore](PsychKinectCore.md), [PsychKinectCore('GrabFrame')](PsychKinectCore-GrabFrame.md), [PsychKinectCore('GetImage')](PsychKinectCore-GetImage.md)</sub>
