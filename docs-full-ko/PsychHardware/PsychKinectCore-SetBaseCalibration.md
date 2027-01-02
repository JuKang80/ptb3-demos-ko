# PsychKinectCore('SetBaseCalibration') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychKinectCore-SetBaseCalibration
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychKinectCore('SetBaseCalibration') — 카메라 보정 행렬 설정·조회](../../docs/PsychHardware/PsychKinectCore-SetBaseCalibration.md)

---

##### Psychtoolbox > PsychKinectCore.{mex*} 하위 함수

```matlab
[...old parameter settings in order of inputs... ] = PsychKinect('SetBaseCalibration', kinectPtr, depthsIntrinsics, rgbIntrinsics, rgbRotation, rgbTranslation, depthsUndistort, rgbUndistort, depthBaseAndOffset);
```

Kinect 장치 `kinectPtr`의 카메라 보정 행렬을 설정하거나 조회합니다.

이 함수는 Kinect 원시 센서 데이터로부터 3D 장면을 3D 재구성하는 데 필요한 여러 매개변수를 지정합니다.
사용 중인 Kinect 고유의 매개변수를 구하려면 외부 서드파티 카메라 보정 도구를 사용해야 합니다. 이 함수를 통해 갱신된 매개변수를 제공하지 않으면 드라이버는 기준 Kinect 장치의 내장 기본값을 사용합니다. 이를 통해 빠른 테스트와 실험을 위해 최소한 무난한 결과를 얻을 수 있습니다.
광학 왜곡 보정 매개변수(6번째 및 7번째 인자)는 드라이버의 초기 버전이나 고속 3D 미리보기 모드에서는 사용되지 않을 수 있습니다. 이러한 구성에서는 해당 인자를 받아들이지만 조용히 무시합니다.

- `depthsIntrinsics`: 깊이 카메라의 내부 매개변수(intrinsic parameters) 벡터 `[fx, fy, cx, cy]`.
- `rgbIntrinsics`: RGB 비디오 카메라의 내부 매개변수 벡터 `[fx, fy, cx, cy]`.
- `rgbRotation`: 깊이 카메라에 대한 컬러 카메라의 회전을 인코딩하는 `3x3` 회전 행렬.
- `rgbTranslation`: 깊이 카메라에 대한 컬러 카메라의 평행 이동을 인코딩하는 3성분 이동 벡터.
- `depthsUndistort`: 깊이 카메라의 왜곡 보정 매개변수 `[k1,k2,p1,p2,k3]`.
- `rgbUndistort`: RGB 비디오 카메라의 왜곡 보정 매개변수 `[k1,k2,p1,p2,k3]`.
- `depthBaseAndOffset`: 2개 요소 벡터 `[kinectDepthBase, kinectDephOffset]`.

### 참고 (See also)
