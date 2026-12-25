# PsychVRHMD('PrepareRender') — 새 스테레오 프레임 렌더링 시작과 트래킹 상태 반환

- 원문: https://psychtoolbox.org/docs/PsychVRHMD
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명, 단독 페이지 존재는 미확인)

`state = PsychVRHMD('PrepareRender', hmd [, userTransformMatrix][, reqmask=1][, targetTime]);`

새 3D 렌더링 스테레오 프레임의 렌더링 사이클 시작을 표시해요. 헤드 트래킹 데이터를 바탕으로 3D 입체 장면 렌더링에 유용한 정보를 담은 구조체 `state`를 반환해요. `hmd`는 트래킹 데이터를 제공하고 렌더링된 내용을 표시할 HMD 핸들이에요.

`reqmask`는 `state`에 어떤 정보를 반환할지 정하며 기본값은 1이에요. 일부 정보는 계산 비용이 크므로 실제로 필요한 것만 요청해야 해요. `targetTime`은 렌더링된 프레임이 표시될 것으로 예상되는 시각으로, 드라이버가 카메라·눈·머리 자세를 더 잘 예측하는 데 쓸 수 있어요. 생략하면 구현마다 다르지만 대체로 좋은 결과를 주는 값(예: 다음 비디오 프레임 스캔아웃 중간 시점)을 써요.

`userTransformMatrix`는 선택적인 4x4 우측 좌표계(RHS) 변환 행렬이에요. 트래킹된 머리 자세에 전역 변환으로 적용된 뒤 카메라 변환 같은 결과가 계산돼요. 가상 머리와 눈·카메라를 3D 장면 안에서 옮겨 관찰자 움직임이 헤드셋의 실제 트래킹 공간에 제한되지 않게 할 수 있어요. 전형적으로는 관찰자를 어떤 3D 위치에 놓고 전역 시선 방향(헤딩 각도, 요 방향, y축 회전)을 정하는 이동·회전 결합 행렬이에요. 생략하면 단위 변환이라 아무 동작도 하지 않아요.

`state.tracked`는 항상 들어 있으며 이 프레임의 헤드 트래킹 상태를 비트로 알려요. +1은 머리 방향이 트래킹됨, +2는 Oculus Rift DK2나 Rift CV1 카메라 같은 절대 위치 트래커로 머리 위치가 트래킹됨, +128은 HMD가 실제로 피험자 머리에 착용돼 시각 내용을 표시 중임을 뜻해요. +128이 없으면 HMD가 꺼져 비어 있거나 어둡거나, 다른 애플리케이션에 접근권을 잃은 상태예요.

`state.SessionState`도 항상 들어 있으며 VR 세션 상태를 비트로 알려요. +1은 우리 렌더링이 HMD로 가고 있어 제어권이 있음(없으면 건강·안전 경고 표시 중이거나 Oculus GUI가 제어 중일 수 있음), +2는 HMD가 존재하고 활성 상태, +4는 HMD가 사용자 머리에 착용됨, +8은 DisplayLost 상태라 복구하려면 Psychtoolbox 세션을 완전히 종료해야 함, +16은 ShouldQuit로 사용자 인터페이스가 세션 자발 종료를 요청함, +32는 ShouldRecenter로 트래킹 원점 재중심·재보정을 요청함을 뜻해요.

## reqmask 값 (합산 가능)

- +1: 왼쪽·오른쪽 눈 카메라 행렬을 반환해요. `state.modelView{1}`과 `{2}`의 4x4 행렬을 OpenGL GL_MODELVIEW 행렬로 바로 쓸 수 있어요. `state.cameraView{1}`·`{2}`는 그 역행렬로 세계 기준 좌표계에 대한 눈 카메라 위치·방향을 나타내며 Horde3D 같은 3D 엔진 카메라 정의에 쓸 수 있어요. 트래킹·예측된 머리 자세는 `state.localHeadPoseMatrix`, `userTransformMatrix` 적용 후 전역 머리 자세는 `state.globalHeadPoseMatrix`에 들어요.
- +2: 트래킹된 왼쪽·오른쪽 손(핸드 트래킹 컨트롤러) 위치·방향 행렬을 반환해요. `state.handStatus(1)`·`(2)`는 각 손 트래킹 상태(0=트래킹 안 됨, 1=방향, 2=위치, 3=방향+위치)이고 0이면 나머지 정보는 무효예요. 로컬·전역 손 자세 행렬과 전역 역행렬이 `state.localHandPoseMatrix`, `state.globalHandPoseMatrix`, `state.globalHandPoseInverseMatrix`에 들어요.
- +4: 내장 아이트래킹 하드웨어가 있는 장치에서 가장 최근 시선 정보를 반환해요. 최신 측정값일 수도, `targetTime`에 대해 보간·외삽으로 예측한 값일 수도 있어요. 시선 타임스탬프가 `targetTime`과 같으면 예측 시선일 수 있다는 신호예요. `state.gazeRaw`는 새 데이터가 없으면 빈 `[]`이고 형식은 API·구현마다 달라 디버깅용에 가까워요. 배열 길이는 방식에 따라 1~3개(단안, 양안, 양안+합성 사이클롭스 눈)일 수 있어 스크립트가 모두 처리해야 해요. `state.gazeStatus(i)`는 0=없음, +1=있음, +2=있고 어느 정도 신뢰 가능이며 3이 아닌 값은 신뢰하지 않는 편이 좋아요. `state.gazeTime(i)`는 시선 정보가 유효한 시각 타임스탬프이거나 유효한 값이 없으면 NaN이에요. 2D 형식 `state.gazePos{i}`는 온스크린 창 픽셀 좌표 `[x,y]`이고, 3D 형식 `state.gazeRayLocal{i}`·`state.gazeRayGlobal{i}`는 눈 광학 중심 `gazeC`와 방향 `gazeD`로 시선 광선을 정의해요. 선택 정보로 `state.gazeConfidence(i)`(현재 모든 트래커에서 미지원, NaN 반환), `state.gazeEyeOpening(i)`(0=닫힘~1=완전 열림), `state.gazeEyePupilDiameter(i)`(추정 동공 지름, mm로 추정), `state.gazeEyeConvergenceDistance`가 있을 수 있고, 없으면 빈 벡터나 NaN이 반환돼요.
- +8: 적합한 OpenXR 시스템에서 관절형 핸드 트래킹 정보를 요청해요. 최신 측정값일 수도 `targetTime` 예측값일 수도 있어요. 손 id는 1=왼쪽, 2=오른쪽이고 관절은 26개가 정의돼 있어요. `state.trackedHandStatus(hand)`, `state.trackedJoints(hand, joint)`, `state.trackedJointsRadius(hand, joint)`(미터), `state.trackedJointsPosition(hand, 1:3, joint)`, `state.trackedJointsOrientationQuat(hand, 1:4, joint)`, `state.localJointPoseMatrix{hand}`, `state.globalJointPoseMatrix{hand}`가 들어요. 조준·핀치 제스처를 지원하면 `state.aimPoseStatus(hand)`(+1 조준 자세 계산됨, +2 유효, +4 검지-엄지, +8 중지-엄지, +16 약지-엄지, +32 새끼-엄지 핀치), `state.pinchStrengths{hand}`(0~1 정규화 4원소), `state.localAimPoseMatrix{hand}`, `state.globalAimPoseMatrix{hand}`가 정의돼요. 지원하지 않으면 aimPoseStatus는 0, pinchStrengths는 [-1,-1,-1,-1], 조준 행렬은 모두 0이에요. 26개 관절 상수는 `OVR.XR_HAND_JOINT_PALM = 0 + 1`부터 `OVR.XR_HAND_JOINT_LITTLE_TIP = 25 + 1`까지 손바닥·손목·각 손가락 마디 순서로 정의돼요.

원문은 이 뒤에 "More flags to follow…"라고 적어 추가 플래그가 이어질 수 있음을 알려요.

[역주] 원문에 "treshold"(threshold), "date"(data로 보임), "Iow."(i.e.로 보임) 표기가 있어요. gazePos 설명에서 오른쪽 눈 버퍼 선택 예시도 왼쪽과 같은 `SelectStereoDrawBuffer', win, 0`으로 적혀 있어 원문 오류로 보이지만 실제 값은 미확인이에요.
