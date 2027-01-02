# PsychOculusVRCore('GetTrackingState') — 머리 위치·방향 추적 상태 조회

> 📘 원문 번역본: [PsychOculusVRCore('GetTrackingState') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-GetTrackingState.md)

Oculus 장치의 현재 또는 지정 시각(`predictionTime`) 기준 예측 머리 포즈·속도·가속도·카메라·IMU 원시 센서 데이터를 구조체로 반환합니다.

## 자주 쓰는 예시

```matlab
state = PsychOculusVRCore('GetTrackingState', oculusPtr, 0.01);
headPos = state.HeadPose(1:3);   % [x, y, z] (m)
headQuat = state.HeadPose(4:7);  % [rx, ry, rz, rw]
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oculusPtr` | Oculus 장치 핸들 | 필수 |
| `predictionTime` | 머리 위치·방향을 예측할 목표 시각(초 단위; `0`이면 예측 없이 최신 측정값 반환) | `0` |
| `state` *(반환)* | `Time`, `Status`, `HeadPose`, `HeadLinearSpeed`, `HeadAngularSpeed`, `CameraPose`, `RawSensor*`, `IMUReadoutTime` 등 구조체 | — |

## 주의할 점

- `state.Status`는 비트마스크입니다(`+1`=방향 추적, `+2`=위치 추적, `+4`=카메라 포즈 추적, `+32`=위치 추적 하드웨어 연결, `+128`=HMD 디스플레이 연결).
- `HeadPose`는 `[x, y, z, rx, ry, rz, rw]`(미터 + 쿼터니언) 형식이며, `RawSensorAcceleration`(m/s^2)·`RawSensorGyroRate`(rad/s)·`RawMagnetometer`(가우스)·`SensorTemperature`(°C) 등 원시 IMU 값도 함께 제공합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-GetTrackingState](https://psychtoolbox.org/docs/PsychOculusVRCore-GetTrackingState) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVRCore('Start')](PsychOculusVRCore-Start.md), [PsychOculusVRCore('Stop')](PsychOculusVRCore-Stop.md)</sub>
