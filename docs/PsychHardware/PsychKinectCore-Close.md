# PsychKinectCore('Close') — Kinect 장치 연결 닫기

> 📘 원문 번역본: [PsychKinectCore('Close') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychKinectCore-Close.md)

핸들로 지정한 Microsoft Kinect 장치와의 연결을 닫고 자원을 해제합니다.

## 자주 쓰는 예시

```matlab
kinectPtr = PsychKinect('Open', 0);
% 깊이·컬러 프레임 캡처 수행
PsychKinect('Close', kinectPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `kinectPtr` | `PsychKinect('Open')`으로 얻은 Kinect 장치 핸들 | 필수 |

## 주의할 점

- 열려 있는 Kinect 연결이 없으면 오류 없이 아무 동작도 하지 않습니다.
- 대부분의 스크립트에서는 `PsychKinectCore`를 직접 부르기보다 고수준 래퍼인 `PsychKinect('Close', kinectPtr)` 형식으로 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychKinectCore-Close](https://psychtoolbox.org/docs/PsychKinectCore-Close) · 확인: 2026-12-26 · 관련: [PsychKinect](PsychKinect.md), [PsychKinectCore](PsychKinectCore.md), [PsychKinectCore('Open')](PsychKinectCore-Open.md), [PsychKinectCore('Stop')](PsychKinectCore-Stop.md)</sub>
