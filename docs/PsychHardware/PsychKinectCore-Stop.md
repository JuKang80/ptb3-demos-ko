# PsychKinectCore('Stop') — 영상·깊이 캡처 중지

> 📘 원문 번역본: [PsychKinectCore('Stop') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychKinectCore-Stop.md)

실행 중인 Microsoft Kinect 장치의 컬러·깊이 프레임 캡처를 중지합니다.

## 자주 쓰는 예시

```matlab
PsychKinect('Start', kinectPtr);
% 프레임 캡처 루프 수행
PsychKinect('Stop', kinectPtr);
PsychKinect('Close', kinectPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `kinectPtr` | `PsychKinect('Open')`으로 얻은 Kinect 장치 핸들 | 필수 |

## 주의할 점

- `Stop`은 캡처 스트림만 중단하며 장치 연결 자체는 유지합니다. 장치 자원을 완전히 해제하려면 `PsychKinect('Close', kinectPtr)`를 호출합니다.
- 대부분의 스크립트에서는 `PsychKinectCore` 대신 고수준 래퍼인 `PsychKinect('Stop', kinectPtr)` 형식으로 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychKinectCore-Stop](https://psychtoolbox.org/docs/PsychKinectCore-Stop) · 확인: 2026-12-26 · 관련: [PsychKinect](PsychKinect.md), [PsychKinectCore](PsychKinectCore.md), [PsychKinectCore('Start')](PsychKinectCore-Start.md), [PsychKinectCore('Close')](PsychKinectCore-Close.md)</sub>
