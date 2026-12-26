# PsychOpenHMDVRCore('GetTrackingState') — 머리·손 추적 상태 조회

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVRCore-GetTrackingState
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[state, touch] = PsychOpenHMDVRCore('GetTrackingState', openhmdPtr [, predictionTime=0]);`

OpenHMD 장치 `openhmdPtr`의 머리 위치와 방향 추적 현재 상태를 반환해요.

`predictionTime`을 초 단위로 주면 추적 하드웨어의 최신 측정값을 바탕으로 그 목표 시각의 머리 위치와 방향을 예측해요. `predictionTime`을 생략하거나 0으로 두면 예측을 하지 않고 최신 측정값에 기반한 현재 상태를 반환해요. 참고로 HMD 장치 종류와 libopenhmd 라이브러리 버전에 따라 일부 필드는 업데이트되지 않을 수 있어요. 또 `predictionTime`은 아직 구현되지 않아 조용히 무시돼요.

`state`는 다음 값을 알려 주는 필드를 가진 구조체예요.

- `Time` = 예측된 추적 상태의 시각(초)이에요.
- `Status` = 추적 상태 플래그예요. +1 = 머리 방향 추적됨, +2 = 머리 위치 추적됨, +4 = 카메라 자세 추적됨, +32 = 위치 추적 하드웨어 연결됨, +128 = HMD 디스플레이가 연결돼 있고 사용 가능해요.

[역주] 원문은 `+4 = Camera pose tracked +32`로 적어 +4 항목 뒤에 쉼표나 마침표가 없어요.

- `HeadPose` = 머리 위치 `[x, y, z]` (미터)와 쿼터니언 `[rx, ry, rz, rw]`로 나타낸 회전이에요. 모두 벡터 `[x,y,z,rx,ry,rz,rw]` 형태예요.
- `HeadLinearSpeed` = 선형 속도 `[vx,vy,vz]` (미터/초)예요.
- `HeadAngularSpeed` = 각속도 `[rx,ry,rz]` (라디안/초)예요.
- `HeadLinearAcceleration` = 선형 가속도 `[ax,ay,az]` (미터/초^2)예요.
- `HeadAngularAcceleration` = 각가속도 `[rax,ray,raz]` (라디안/초^2)예요.

### 터치 컨트롤러 위치와 방향

반환 인자 `touch`는 구조체 2개로 된 구조체 배열이에요. touch(1)에는 사용자 왼손(= 왼쪽 터치 컨트롤러)의 추적 상태와 추적된 자세 정보가, touch(2)에는 오른손(= 오른쪽 터치 컨트롤러) 정보가 들어 있어요.

이 구조체들은 `state`가 반환하는 머리(= HMD) 추적 데이터와 구조가 매우 비슷해요.

- `Time` = 반환된 손/컨트롤러 추적 상태의 시각(초)이에요.
- `Status` = 추적 상태 플래그예요. 0 = 손/컨트롤러 추적 정보 없음, 즉 터치 센서가 연결되지 않았어요. +1 = 손 방향 추적됨, +2 = 손 위치 추적됨이에요.
- `HandPose` = 손의 위치와 방향이에요. `HeadPose`와 같은 일반적인 [x,y,z,rx,ry,rz,rw] 벡터 형태예요.
- `HandLinearSpeed` = 손 선형 속도 `[vx,vy,vz]` (미터/초)예요.
- `HandAngularSpeed` = 손 각속도 `[rx,ry,rz]` (라디안/초)예요.
- `HandLinearAcceleration` = 손 선형 가속도 `[ax,ay,az]` (미터/초^2)예요.
- `HandAngularAcceleration` = 손 각가속도 `[rax,ray,raz]` (라디안/초^2)예요.

같이 보기: `Start`, `Stop`, `GetInputState`
