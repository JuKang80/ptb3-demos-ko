# PsychOculusVRCore('GetTrackingState') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-GetTrackingState
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychOculusVRCore('GetTrackingState') — 머리 위치·방향 추적 상태 조회](../../docs/PsychHardware/PsychOculusVRCore-GetTrackingState.md)

---

##### Psychtoolbox > PsychOculusVRCore.{mex*} 하위 함수

```matlab
state = PsychOculusVRCore('GetTrackingState', oculusPtr [, predictionTime=0]);
```

Oculus 장치 `oculusPtr`의 머리 위치 및 방향 추적의 현재 상태를 반환합니다.

`predictionTime`(초 단위)이 지정되면 추적 하드웨어의 최신 측정값을 기반으로 목표 시각 `predictionTime`에서의 머리 위치와 방향을 예측합니다. `predictionTime`을 생략하거나 `0`으로 설정하면 예측을 수행하지 않고 최신 측정값에 기반한 현재 상태를 반환합니다.

`state`는 다음 값을 보고하는 필드로 구성된 구조체(struct)입니다.

- `Time`: 예측된 추적 상태의 시각(초 단위).
- `Status`: 추적 상태 플래그. `+1` = 머리 방향 추적됨, `+2` = 머리 위치 추적됨, `+4` = 카메라 포즈 추적됨, `+32` = 위치 추적 하드웨어 연결됨, `+128` = HMD 디스플레이가 연결되어 사용 가능함.
- `HeadPose`: 미터 단위의 머리 위치 `[x, y, z]`와 쿼터니언(quaternion) 회전 `[rx, ry, rz, rw]`을 하나로 합친 벡터 `[x, y, z, rx, ry, rz, rw]`.
- `HeadLinearSpeed`: 선속도 `[vx, vy, vz]` (meters/sec).
- `HeadAngularSpeed`: 각속도 `[rx, ry, rz]` (radians/sec).
- `HeadLinearAcceleration`: 선가속도 `[ax, ay, az]` (meters/sec^2).
- `HeadAngularAcceleration`: 각가속도 `[rax, ray, raz]` (radians/sec^2).
- `CameraPose`: `HeadPose`와 동일한 형식의 위치 및 방향 쿼터니언 벡터.
- `LeveledCameraPose`: `CameraPose`와 같지만 세계 좌표계의 중력 벡터(gravity vector)에 정렬된 포즈.
- `CameraFrustumHVFov`: 추적 카메라의 수평 및 수직 시야각(라디안 단위).
- `CameraFrustumNearFarZInMeters`: 카메라 뷰 절두체(view frustum)의 근거리 및 원거리 한계(미터 단위).
- `LastCameraFrameCounter`: 추적 카메라의 마지막 카메라 프레임 카운터 값.
- `RawSensorAcceleration`: 가속도계(accelerometer)의 원시 측정값(m/sec^2).
- `RawSensorGyroRate`: 자이로미터(gyrometer)의 원시 측정값(rad/s).
- `RawMagnetometer`: 원시 자기장 측정값(gauss).
- `SensorTemperature`: 센서 온도(섭씨 도).
- `IMUReadoutTime`: 마지막 IMU 샘플의 판독 시각(초 단위).

### 관련 항목

`Start`, `Stop`
