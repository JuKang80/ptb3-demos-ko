# PsychKinectCore('GrabFrame') — 새 캡처 프레임 폴링·대기

> 📘 원문 번역본: [PsychKinectCore('GrabFrame') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychKinectCore-GrabFrame.md)

Kinect 장치의 내부 버퍼 큐에서 새 캡처 프레임이 도착했는지 폴링하거나 대기해 꺼내며, 이전 프레임은 자동으로 해제합니다.

## 자주 쓰는 예시

```matlab
[result, cts, age] = PsychKinect('GrabFrame', kinectPtr, 1, 1);
if result == 1
    [rawImg, width, height] = PsychKinect('GetImage', kinectPtr);
    PsychKinect('ReleaseFrame', kinectPtr);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `kinectPtr` | `PsychKinect('Open')`으로 얻은 Kinect 장치 핸들 | 필수 |
| `waitMode` | `1`=새 프레임이 올 때까지 블로킹 대기, `0`=논블로킹 폴링 | `1` |
| `mostrecent` | `1`=가장 최근 프레임 반환(오래된 프레임 폐기, 저지연 실시간용), `0`=순서대로 반환 | `0` |
| `result`, `cts`, `age` *(반환)* | 상태(`0`=프레임 없음, `1`=성공, `2`=오류) / 캡처 타임스탬프 / 버퍼 큐 대기 프레임 수 | — |

## 주의할 점

- 가져온 프레임 사용이 끝나면 `PsychKinect('ReleaseFrame', kinectPtr)`로 버퍼 큐에 반환해야 합니다.
- 대부분의 스크립트에서는 `PsychKinectCore` 대신 고수준 래퍼인 `PsychKinect('GrabFrame', ...)` 형식으로 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychKinectCore-GrabFrame](https://psychtoolbox.org/docs/PsychKinectCore-GrabFrame) · 확인: 2026-12-26 · 관련: [PsychKinect](PsychKinect.md), [PsychKinectCore](PsychKinectCore.md), [PsychKinectCore('GetImage')](PsychKinectCore-GetImage.md), [PsychKinectCore('GetDepthImage')](PsychKinectCore-GetDepthImage.md), [PsychKinectCore('ReleaseFrame')](PsychKinectCore-ReleaseFrame.md)</sub>
