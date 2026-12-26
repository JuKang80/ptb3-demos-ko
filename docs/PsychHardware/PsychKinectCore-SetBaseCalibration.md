# PsychKinectCore('SetBaseCalibration') — 카메라 보정 행렬 설정·조회

- 원문: https://psychtoolbox.org/docs/PsychKinectCore-SetBaseCalibration
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

호출 구문은 `[…old parameter settings in order of inputs… ] = PsychKinect('SetBaseCalibration', kinectPtr, depthsIntrinsics, rgbIntrinsics, rgbRotation, rgbTranslation, depthsUndistort, rgbUndistort, depthBaseAndOffset);`예요. `kinectPtr` 상자의 카메라 보정 행렬을 설정하거나 가져와요.

이 함수는 Kinect 원본 센서 데이터에서 3차원 장면을 복원하는 데 필요한 여러 파라미터를 지정해요. 자기 Kinect의 구체적인 파라미터는 외부 타사 카메라 보정 도구로 정해야 해요. 이 함수로 갱신한 파라미터를 주지 않으면 드라이버는 기준 Kinect 상자의 내장 기본값을 쓰며, 빠른 테스트와 실험에서는 그럭저럭 괜찮은 결과를 얻을 수 있다고 적어요.

광학 왜곡 보정 파라미터(6번째와 7번째 인자)는 초기 드라이버 버전이나 빠른 3차원 미리보기 모드에서는 쓰이지 않을 수 있어요. 그런 구성에서는 받아들이기만 하고 조용히 무시해요.

- `depthsIntrinsics`: 깊이 카메라의 내부 파라미터 벡터 `[fx, fy, cx, cy]`예요.
- `rgbIntrinsics`: RGB 비디오 카메라의 내부 파라미터 벡터 `[fx, fy, cx, cy]`예요.
- `rgbRotation`: 깊이 카메라를 기준으로 한 컬러 카메라의 회전을 나타내는 3x3 회전 행렬이에요.
- `rgbTranslation`: 깊이 카메라를 기준으로 한 컬러 카메라의 이동을 나타내는 3개 성분 이동 벡터예요.
- `depthsUndistort`: 깊이 카메라의 왜곡 보정 파라미터 `[k1,k2,p1,p2,k3]`예요.
- `rgbUndistort`: RGB 비디오 카메라의 왜곡 보정 파라미터 `[k1,k2,p1,p2,k3]`예요.
- `depthBaseAndOffset`: 2개 원소 벡터 `[kinectDepthBase, kinectDephOffset]`예요.

[역주] 원문은 undistoration이라고 적고, kinectDephOffset의 Deph는 Depth의 오타로 보여요. allows to get 문법과 depths 표기도 원문 그대로예요. 페이지 제목은 PsychKinectCore('SetBaseCalibration')인데 호출 구문은 PsychKinect('SetBaseCalibration', …)로 적혀 있어요.
