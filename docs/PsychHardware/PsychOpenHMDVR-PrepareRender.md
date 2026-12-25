# PsychOpenHMDVRCore('PrepareRender') — 렌더링 사이클 시작 표시

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`state = PsychOpenHMDVRCore('PrepareRender', hmd [, userTransformMatrix][, reqmask=1][, targetTime]);`

새 3D 렌더링 스테레오프레임의 렌더링 사이클 시작을 표시해요. 머리 추적 데이터를 바탕으로 3D 스테레오 렌더링에 쓸 만한 정보를 담은 구조체 `state`를 반환해요.

- `hmd` — 추적 데이터를 제공하고 렌더링된 내용을 표시용으로 받는 HMD의 핸들이에요.
- `reqmask` — 구조체 `state`로 반환을 요청하는 정보 종류를 정의해요. 일부 정보는 계산 비용이 크니 실제로 필요한 것만 조회하세요.
- `targetTime` — 렌더링된 프레임이 표시될 것으로 예상되는 시각이에요. 드라이버가 이미지용 카메라·눈·머리 자세를 더 잘 예측하는 데 쓸 수 있어요. 값을 생략하면 구현에 따라 다르지만 일반적으로 좋은 결과를 준다고 알려진 목표 시각, 예컨대 다음 비디오 프레임 주사(scanout)의 중간 지점을 써요.
- `userTransformMatrix` — 선택적인 4x4 오른손 좌표계(RHS) 변환 행렬이에요. 카메라 변환처럼 머리 자세를 바탕으로 결과를 계산하기 전에, 추적된 머리 자세에 전역 변환으로 적용돼요. "가상 머리"와 그에 따른 가상 눈·카메라를 3D 장면 안에서 옮기는 데 쓸 수 있어, 관찰자 움직임이 헤드셋의 실제 추적 볼륨에 제한되지 않아요. 전형적인 `userTransformMatrix`는 관찰자를 공간의 3D 위치에 놓고 전역 바라보는 방향, 즉 헤딩 각도·요(yaw) 방향·3D 공간의 y축 회전을 정의하는 이동과 회전의 결합 행렬이에요. 머리 자세 추적 결과는 이 전역 변환을 기준으로 동작해요. 생략하면 단위 변환이 기본값이라 아무것도 하지 않아요.

`state`에는 항상 이 프레임의 머리 추적 상태를 알리는 비트를 담은 `state.tracked` 필드가 있어요. +1 플래그는 머리 방향이 추적됨을, +2 플래그는 OpenHMD Rift DK2 카메라 같은 절대 위치 추적기로 머리 위치가 추적됨을 뜻해요. +128 플래그도 반환하는데, HMD가 실제로 피험자 머리에 착용돼 시각 내용을 표시 중임을 뜻해요. 실제 HMD 표시 상태는 감지할 수 없지만 다른 드라이버와의 호환을 위해 이렇게 해요.

`state`에는 VR 세션 상태를 알리는 비트를 담은 `state.SessionState` 필드도 항상 있어요. 이 OpenHMD 드라이버에서는 ShouldQuit, ShouldRecenter, DisplayLost 조건도, HMD가 사용자 머리에 착용됐는지도 감지할 수 없어 항상 +7을 반환해요. +1 = 렌더링이 HMD로 가요, 즉 우리가 HMD를 제어해요. 이게 없으면 건강·안전 경고가 표시되며 확인을 기다리는 중이거나 다른 애플리케이션이 제어 중일 수 있어요. +2 = HMD가 있고 활성 상태예요. +4 = HMD가 사용자 머리에 착용됐어요. +8 = DisplayLost 조건이에요. 하드웨어·소프트웨어 오작동이라 회복하려면 이 Psychtoolbox 세션을 완전히 종료해야 해요. +16 = ShouldQuit이에요. 사용자 인터페이스·사용자가 이 세션을 자발적으로 끝내 달라고 해요. +32 = ShouldRecenter예요. 사용자 인터페이스가 추적 원점을 다시 맞추거나 보정해 달라고 해요.

`reqmask`는 기본값이 1이고 다음 값을 더해 쓸 수 있어요.

- +1 = 왼쪽·오른쪽 "눈 카메라" 행렬을 반환해요. 장면 렌더링용 OpenGL GL_MODELVIEW 행렬로 바로 쓸 수 있어요. 왼쪽·오른쪽 눈의 4x4 행렬이 `state.modelView{1}`과 `{2}`에 들어 있어요. 또 세계 기준 프레임에 대한 "눈 카메라"의 위치와 방향을 설명하는 위치·방향 4x4 카메라 뷰 행렬을 반환해요. `state.modelView{}`의 역행렬이에요. 이 행렬은 Horde3D 3D 엔진으로 복잡한 3D 장면을 렌더링하는 카메라를 정의하는 데 바로 쓸 수 있어요. 왼쪽·오른쪽 눈 행렬이 `state.cameraView{1}`과 `state.cameraView{2}`에 들어 있어요. 추가로 추적·예측된 머리 자세가 `state.localHeadPoseMatrix`에, `userTransformMatrix`를 적용한 뒤의 전역 머리 자세가 `state.globalHeadPoseMatrix`에 반환돼요. 이것이 카메라 변환 행렬 계산의 바탕이에요.
- +2 = 사용자의 추적된 왼쪽·오른쪽 손 행렬, 즉 추적된 왼쪽·오른쪽 손 추적 컨트롤러의 위치와 방향을 반환해요. 이 OpenHMD 드라이버는 손 추적을 지원하지 않으므로 하드코딩된 중립 결과를 보고하고 `state.handStatus`를 0 = "추적 안 됨/유효하지 않은 데이터"로 보고해요. `state.handStatus(1)`은 왼쪽 손 추적 상태로 0 = 추적 안 됨이며, 뒤의 정보가 전부 유효하지 않아 의미 있게 쓸 수 없음을 알려요. `state.handStatus(2)`는 오른쪽 손 추적 상태로 0 = 추적 안 됨이에요. `state.localHandPoseMatrix{1}`은 손 위치와 방향이 인코딩된 4x4 OpenGL 오른손 기준 프레임 행렬로, 추적된 왼쪽 손 "안으로/기준으로" 무언가를 렌더링하는 올바른 GL_MODELVIEW 변환을 정의해요. 원점에서 쉬는 손에 대한 4x4 단위 행렬이에요. `state.localHandPoseMatrix{2}`는 오른쪽 손에 대해 같아요. `state.globalHandPoseMatrix{1}`은 `userTransformMatrix * state.localHandPoseMatrix{1}`로, 전달된 `userTransformMatrix`로 변환된 왼쪽 손 자세예요. `state.globalHandPoseMatrix{2}`는 오른쪽 손에 대해 같아요. `state.globalHandPoseInverseMatrix{1}`은 충돌 검사·가상 물체 잡기를 위한 `globalHandPoseMatrix{1}`의 역행렬이에요. `state.globalHandPoseInverseMatrix{2}`는 오른쪽 손에 대해 같아요.

플래그는 더 추가될 예정이라고 해요.

[역주] PsychOpenHMDVR 메인 페이지에 실린 하위 명령인데 호출 구문은 `PsychOpenHMDVRCore`로 적혀 있어요. 또 cameraView 설명은 별도 플래그 번호 없이 +1 설명 뒤 코드 블록으로 이어져, +1에 포함되는지는 원문만으로 미확인이에요.
