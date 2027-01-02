# PsychKinectCore('SetAngle') — Kinect 기울기 각도 설정

> 📘 원문 번역본: [PsychKinectCore('SetAngle') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychKinectCore-SetAngle.md)

지정한 Microsoft Kinect 장치의 모터 기울기(tilt) 각도를 도(degree) 단위로 설정합니다.

## 자주 쓰는 예시

```matlab
kinectPtr = PsychKinect('Open', 0);
PsychKinect('SetAngle', kinectPtr, 10);   % 위쪽으로 +10도 기울이기
PsychKinect('Close', kinectPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `kinectPtr` | `PsychKinect('Open')`으로 얻은 Kinect 장치 핸들 | 필수 |
| `angle` | 설정할 기울기 각도(허용 범위 `-30` ~ `+30`도) | 필수 |

## 주의할 점

- 허용 각도 범위는 `-30`도에서 `+30`도까지입니다.
- 대부분의 스크립트에서는 `PsychKinectCore` 대신 고수준 래퍼인 `PsychKinect('SetAngle', kinectPtr, angle)` 형식으로 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychKinectCore-SetAngle](https://psychtoolbox.org/docs/PsychKinectCore-SetAngle) · 확인: 2026-12-26 · 관련: [PsychKinect](PsychKinect.md), [PsychKinectCore](PsychKinectCore.md), [PsychKinectCore('Open')](PsychKinectCore-Open.md), [PsychKinectCore('Close')](PsychKinectCore-Close.md)</sub>
