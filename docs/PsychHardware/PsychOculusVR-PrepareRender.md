# PsychOculusVRCore('PrepareRender') — 입체 프레임 렌더링 시작

- 원문: https://psychtoolbox.org/docs/PsychOculusVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`state = PsychOculusVRCore('PrepareRender', hmd [, userTransformMatrix][, reqmask=1][, targetTime]);`

새 3D 입체 프레임 렌더링 사이클의 시작을 표시하고, 헤드 트래킹 데이터를 바탕으로 입체 렌더링에 쓸 정보를 담은 구조체 `state`를 반환해요. `hmd`는 트래킹 데이터를 주고 렌더링 결과를 표시할 HMD 핸들이에요. `reqmask`는 `state`에 담아 반환할 정보 종류를 정하며 기본값은 1이에요. 일부 정보는 계산 비용이 크므로 실제로 필요한 것만 요청하라고 해요. `targetTime`은 렌더링한 프레임이 표시될 것으로 예상되는 시각으로, 카메라·눈·머리 자세 예측에 쓰일 수 있어요. 생략하면 구현에 따라 정해지지만 대체로 좋은 결과를 주는 값(예: 다음 비디오 프레임 스캔아웃의 중간 지점)을 써요. `userTransformMatrix`는 선택적인 4x4 오른손 좌표계(RHS) 변환 행렬로, 트래킹된 머리 자세에 전역 변환으로 적용돼요. 가상 머리와 눈·카메라를 3D 장면 안에서 옮겨 관찰자 움직임이 헤드셋의 실제 트래킹 볼륨에 제한되지 않게 할 수 있어요. 전형적으로는 관찰자를 3D 공간의 위치에 놓고 전역 시선 방향(헤딩·요·y축 회전)을 정하는 이동+회전 결합 행렬이에요. 생략하면 단위 변환이라 아무 일도 하지 않아요.

`state.tracked` 비트는 이 프레임의 헤드 트래킹 상태를 나타내요. +1은 머리 방향이 트래킹됨, +2는 Oculus Rift DK2 카메라 같은 절대 위치 트래커로 머리 위치가 트래킹됨, +128은 HMD가 실제로 피험자 머리에 착용돼 시각 콘텐츠를 표시 중임을 뜻해요. 실제 HMD 표시 상태는 감지할 수 없지만 다른 드라이버와의 호환을 위해 +128을 반환해요. `state.SessionState` 비트는 VR 세션 상태를 나타내며, 클래식 드라이버는 ShouldQuit, ShouldRecenter, DisplayLost 조건과 착용 여부를 감지할 수 없어 항상 +7을 반환해요. 비트 의미는 +1=렌더링이 HMD로 감(제어권 있음; 없으면 건강·안전 경고 표시 중이거나 Oculus GUI가 제어 중일 수 있음), +2=HMD가 있고 활성 상태, +4=HMD를 머리에 착용함(예: Rift CV1은 머리에 없으면 꺼지거나 화면이 비움), +8=DisplayLost(하드웨어·소프트웨어 오작동, 복구하려면 Psychtoolbox 세션을 완전히 종료해야 함), +16=ShouldQuit(사용자 인터페이스·사용자가 세션 자발 종료를 요청), +32=ShouldRecenter(트래킹 원점 재중심·재보정 요청)예요.

`reqmask` 값은 더해서 조합해요. +1은 왼쪽·오른쪽 눈 카메라 행렬을 반환해요. OpenGL `GL_MODELVIEW` 행렬로 바로 쓸 수 있는 4x4 행렬이 `state.modelView{1}`과 `{2}`에 들어가요. 또 월드 기준 좌표계에 대한 눈 카메라 위치·방향을 나타내는 4x4 카메라 뷰 행렬(`state.cameraView{1}`, `{2}`)도 반환하는데, 이는 `state.modelView{}`의 역행렬이며 Horde3D 엔진으로 복잡한 3D 장면을 렌더링할 때 카메라를 정의하는 데 바로 쓸 수 있어요. 트래킹·예측된 머리 자세는 `state.localHeadPoseMatrix`에, `userTransformMatrix` 적용 후 전역 머리 자세는 `state.globalHeadPoseMatrix`에 들어가며 후자가 카메라 변환 행렬 계산의 바탕이에요. +2는 트래킹된 왼쪽·오른쪽 손(핸드 트래킹 컨트롤러) 행렬을 반환해요. 구 드라이버는 핸드 트래킹을 지원하지 않아 고정된 중립 결과를 보고하고 `state.handStatus`는 0(트래킹 안 됨·유효하지 않은 데이터)이에요. `state.handStatus(1)`은 왼손, `(2)`는 오른손 상태이며 0이면 뒤 정보가 모두 무효해요. `state.localHandPoseMatrix{1}`은 왼손 위치·방향을 담은 4x4 OpenGL 오른손 좌표계 행렬로, 방향이 잡힌 왼손에 상대적으로 렌더링하는 `GL_MODELVIEW` 변환을 정의하며 항상 원점에 놓인 손을 뜻하는 4x4 단위 행렬이에요. `{2}`는 오른손용이에요. `state.globalHandPoseMatrix{1}`은 `userTransformMatrix * state.localHandPoseMatrix{1}`이고 `{2}`는 오른손용이에요. `state.globalHandPoseInverseMatrix{1}`은 왼손 자세에 상대적인 충돌 검사·가상 물체 잡기를 위한 역행렬이고 `{2}`는 오른손용이에요. 원문은 이후 플래그가 더 이어질 것이라고 해요.

[역주] 호출 구문은 `PsychOculusVRCore`로 적혀 있어요. 또 `state.tracked` 설명 문단이 원문에 두 번 반복돼요.
