# PsychKinectCore('Open') — Kinect 장치 연결 열기

> 📘 원문 번역본: [PsychKinectCore('Open') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychKinectCore-Open.md)

지정한 인덱스의 Microsoft Kinect 장치에 연결을 열고, 이후 명령에서 사용할 핸들 `kinectPtr`을 반환합니다.

## 자주 쓰는 예시

```matlab
kinectPtr = PsychKinect('Open', 0, 2, 1);
[starttime, fps] = PsychKinect('Start', kinectPtr);
PsychKinect('Close', kinectPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 연결할 Kinect 장치 인덱스(`0`부터 시작) | `0` (첫 감지 장치) |
| `numbuffers` | 내부 링 버퍼 풀의 최대 프레임 수 | `2` (이중 버퍼링) |
| `bayerFilterMode` | `1`=내장 Bayer 필터로 RGB 변환, `0`=미필터 원본 2D 컬러 센서 데이터, `2`=적외선 깊이 센서 원본 2D 데이터 | `1` |
| `kinectPtr` *(반환)* | 열린 Kinect 장치 핸들 | — |

## 주의할 점

- 별도 후처리 없이 RGB 이미지를 얻으려면 기본값(`bayerFilterMode=1`)을 사용합니다.
- CPU 부하를 낮추고 프레임률을 높이거나 `numbuffers`가 커서 메모리(1/3 수준)를 절약해야 할 때는 `bayerFilterMode=0`을 쓰고 직접 Bayer 복원을 수행합니다.
- `bayerFilterMode > 2`는 향후 확장용 예약 값이며 현재 구현되어 있지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychKinectCore-Open](https://psychtoolbox.org/docs/PsychKinectCore-Open) · 확인: 2026-12-26 · 관련: [PsychKinect](PsychKinect.md), [PsychKinectCore](PsychKinectCore.md), [PsychKinectCore('Start')](PsychKinectCore-Start.md), [PsychKinectCore('Close')](PsychKinectCore-Close.md), [PsychKinectCore('GetImage')](PsychKinectCore-GetImage.md)</sub>
