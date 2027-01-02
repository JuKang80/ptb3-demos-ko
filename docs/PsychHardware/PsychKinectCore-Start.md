# PsychKinectCore('Start') — 영상·깊이 캡처 시작

> 📘 원문 번역본: [PsychKinectCore('Start') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychKinectCore-Start.md)

지정한 Kinect 장치의 컬러 영상과 깊이(depth) 프레임 캡처를 시작하고, 공칭 프레임률과 해상도 정보를 반환합니다.

## 자주 쓰는 예시

```matlab
kinectPtr = PsychKinect('Open', 0, 4);
[startTime, fps, cWidth, cHeight, dWidth, dHeight] = PsychKinect('Start', kinectPtr, 1);
% GrabFrame / GetImage 루프 수행 후 종료
PsychKinect('Stop', kinectPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `kinectPtr` | `PsychKinect('Open')`으로 얻은 Kinect 장치 핸들 | 필수 |
| `dropframes` | 내부 링 버퍼가 가득 찼을 때 정책 (`0`=최신 프레임 폐기, `1`=가장 오래된 프레임 폐기) | `0` |
| `starttime`, `fps`, `cwidth`, `cheight`, `dwidth`, `dheight` *(반환)* | 캡처 시작 시각 / 공칭 프레임률 / 컬러 영상 너비·높이 / 깊이 영상 너비·높이 | — |

## 주의할 점

- 캡처된 프레임은 `Open`에서 지정한 크기의 내부 링 버퍼 큐에 쌓이며, `GrabFrame`으로 꺼낸 뒤 `GetImage`·`GetDepthImage`로 읽어 옵니다.
- 캡처가 끝나면 `PsychKinect('Stop', kinectPtr)`로 중지하고 `Close`로 장치를 닫습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychKinectCore-Start](https://psychtoolbox.org/docs/PsychKinectCore-Start) · 확인: 2026-12-26 · 관련: [PsychKinect](PsychKinect.md), [PsychKinectCore](PsychKinectCore.md), [PsychKinectCore('Open')](PsychKinectCore-Open.md), [PsychKinectCore('GrabFrame')](PsychKinectCore-GrabFrame.md), [PsychKinectCore('Stop')](PsychKinectCore-Stop.md)</sub>
