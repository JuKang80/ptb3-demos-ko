# PsychOculusVRCore('GetTrackingState') — 머리 위치·방향 추적 상태

- 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-GetTrackingState
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`state = PsychOculusVRCore('GetTrackingState', oculusPtr [, predictionTime=0]);`

Oculus 장치 `oculusPtr`의 머리 위치와 방향 추적의 현재 상태를 반환해요.

`predictionTime`을 초 단위로 주면 추적 하드웨어의 최신 측정값을 바탕으로 그 목표 시점의 머리 위치와 방향을 예측해요. 생략하거나 0으로 두면 예측을 하지 않고 최신 측정값에 기반한 현재 상태를 반환해요.

`state`는 다음 값을 보고하는 필드를 가진 구조체예요.

- `Time` — 예측된 추적 상태의 시간(초)이에요.
- `Status` — 추적 상태 플래그예요. +1은 머리 방향 추적 중, +2는 머리 위치 추적 중, +4는 카메라 포즈 추적 중, +32는 위치 추적 하드웨어 연결됨, +128은 HMD 디스플레이가 연결돼 사용 가능함을 뜻해요.
- `HeadPose` — 머리 위치 `[x, y, z]` (미터)와 쿼터니언 `[rx, ry, rz, rw]` 회전을 벡터 `[x,y,z,rx,ry,rz,rw]`로 담아요.
- `HeadLinearSpeed` — 선형 속도 `[vx,vy,vz]` (미터/초)예요.
- `HeadAngularSpeed` — 각속도 `[rx,ry,rz]` (라디안/초)예요.
- `HeadLinearAcceleration` — 선형 가속도 `[ax,ay,az]` (미터/초^2)예요.
- `HeadAngularAcceleration` — 각가속도 `[rax,ray,raz]` (라디안/초^2)예요.
- `CameraPose` — `HeadPose`처럼 위치와 방향 쿼터니언을 담은 벡터예요.
- `LeveledCameraPose` — `CameraPose`와 같지만 세계의 중력 벡터에 정렬돼 있어요.
- `CameraFrustumHVFov` — 추적 카메라의 수평·수직 시야각(라디안)이에요.
- `CameraFrustumNearFarZInMeters` — 카메라 뷰 절두체의 가까운·먼 한계(미터)예요.
- `LastCameraFrameCounter` — 추적 카메라의 마지막 카메라 프레임 카운터 값이에요.
- `RawSensorAcceleration` — 원시 가속도계 측정값(m/초^2)이에요.
- `RawSensorGyroRate` — 원시 자이로미터 측정값(rad/s)이에요.
- `RawMagnetometer` — 원시 자기장(가우스)이에요.
- `SensorTemperature` — 센서 온도(섭씨)예요.
- `IMUReadoutTime` — 마지막 IMU 샘플의 판독 시간(초)이에요.

[역주] 원문 `Status` 설명은 "+4 = Camera pose tracked +32"처럼 쉼표가 빠져 있고, `LastCameraFrameCounter` 설명은 "framecounter"로 붙어 있어요.

같이 보기: Start, Stop
