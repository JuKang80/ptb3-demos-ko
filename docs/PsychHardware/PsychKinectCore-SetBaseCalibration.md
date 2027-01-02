# PsychKinectCore('SetBaseCalibration') — 카메라 보정 행렬 설정·조회

> 📘 원문 번역본: [PsychKinectCore('SetBaseCalibration') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychKinectCore-SetBaseCalibration.md)

Kinect 원본 센서 데이터에서 3차원 장면을 복원하는 데 필요한 깊이·컬러 카메라의 내부·외부 보정 파라미터를 설정하고 이전 설정값을 반환합니다.

## 자주 쓰는 예시

```matlab
[oldDepthInt, oldRgbInt, oldRot, oldTrans, oldDepthDist, oldRgbDist, oldBase] = ...
    PsychKinect('SetBaseCalibration', kinectPtr, depthsIntrinsics, rgbIntrinsics, ...
                rgbRotation, rgbTranslation, depthsUndistort, rgbUndistort, depthBaseAndOffset);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `kinectPtr` | `PsychKinect('Open')`으로 얻은 Kinect 장치 핸들 | 필수 |
| `depthsIntrinsics`, `rgbIntrinsics` | 깊이·RGB 카메라 내부 파라미터 벡터 `[fx, fy, cx, cy]` | 선택 |
| `rgbRotation`, `rgbTranslation` | 깊이 카메라 기준 RGB 카메라의 `3x3` 회전 행렬 및 3요소 이동 벡터 | 선택 |
| `depthsUndistort`, `rgbUndistort` | 깊이·RGB 카메라 왜곡 보정 계수 `[k1, k2, p1, p2, k3]` | 선택 |
| `depthBaseAndOffset` | 깊이 기준선·오프셋 2요소 벡터 `[kinectDepthBase, kinectDepthOffset]` | 선택 |
| `old*` *(반환)* | 입력 인자 순서와 동일한 이전 보정 파라미터 값들 | — |

## 주의할 점

- 별도 보정값을 지정하지 않으면 드라이버에 내장된 기준 Kinect 기본값을 사용하므로 간단한 테스트는 그대로 진행할 수 있습니다.
- 개별 장치의 정밀한 보정값은 외부 카메라 보정 도구로 측정해 적용해야 합니다.
- 초기 드라이버 버전이나 빠른 3D 미리보기 모드에서는 왜곡 보정 계수(`depthsUndistort`, `rgbUndistort`)가 조용히 무시될 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychKinectCore-SetBaseCalibration](https://psychtoolbox.org/docs/PsychKinectCore-SetBaseCalibration) · 확인: 2026-12-26 · 관련: [PsychKinect](PsychKinect.md), [PsychKinectCore](PsychKinectCore.md), [PsychKinectCore('Open')](PsychKinectCore-Open.md), [PsychKinectCore('GetDepthImage')](PsychKinectCore-GetDepthImage.md)</sub>
