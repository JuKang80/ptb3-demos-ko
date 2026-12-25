# PsychOculusVR1('PrepareRender') — 새 스테레오 프레임 렌더링 주기 시작 표시

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`state = PsychOculusVR1('PrepareRender', hmd [, userTransformMatrix][, reqmask=1][, targetTime]);`

새로 3D 렌더링할 스테레오 프레임의 렌더링 주기 시작을 표시해요. 헤드 트래킹 데이터를 바탕으로 3D 입체 장면 렌더링에 유용한 여러 정보를 담은 구조체 `state`를 반환해요.

`hmd`는 트래킹 데이터를 제공하고 표시할 렌더링 콘텐츠를 받는 HMD의 핸들이에요. `reqmask`는 구조체 `state`로 반환을 요청하는 정보 종류를 정의해요. 이 정보 중 일부는 계산 비용이 크니 실제로 필요한 정보만 조회하라고 해요. 지원하는 `reqmask` 값은 아래와 같아요. `targetTime`은 렌더링한 프레임이 표시될 것으로 예상되는 시각이에요. 드라이버가 이를 이용해 이미지에 쓸 카메라/눈/머리 자세를 더 잘 예측할 수 있어요. 값을 생략하면 구현에 따라 다르지만 대체로 좋은 결과를 주는 것으로 알려진 목표 시각을 써요. 예를 들어 다음 비디오 프레임 스캔아웃의 중간 지점이에요.

`userTransformMatrix`는 선택 사항인 4x4 오른손 좌표계(RHS) 변환 행렬이에요. 카메라 변환처럼 머리 자세를 바탕으로 결과를 계산하기 전에, 트래킹한 머리 자세에 전역 변환으로 적용돼요. 이를 이용해 "가상 머리"와 그에 따른 가상 눈/카메라를 3D 장면 안에서 이동시킬 수 있어, 관찰자 움직임이 헤드셋의 실제 트래킹 볼륨에 제한되지 않아요. 전형적인 `userTransformMatrix`는 관찰자를 공간의 어떤 3D 위치에 놓고 전역으로 바라보는 방향, 즉 헤딩 각도, 요 방향, 또는 3D 공간에서 y축 둘레 회전을 정의하는 이동과 회전의 결합 행렬이에요. 그러면 머리 자세 트래킹 결과는 이 전역 변환을 기준으로 동작해요. `userTransformMatrix`를 생략하면 기본값은 단위 변환, 즉 아무것도 하지 않아요.

`state`에는 항상 이 프레임의 헤드 트래킹 상태를 비트로 알리는 `state.tracked` 필드가 들어 있어요. +1 플래그는 머리 방향이 트래킹된다는 뜻이에요. +2 플래그는 Oculus Rift DK2나 Rift CV1 카메라 같은 절대 위치 트래커로 머리 위치가 트래킹된다는 뜻이에요. +128 플래그는 HMD가 실제로 피험자의 머리에 착용돼 우리 시각 콘텐츠를 표시하고 있다는 뜻이에요. 이 플래그가 없으면 HMD가 꺼져 있어 빈 화면으로 어둡거나, 다른 애플리케이션에 접근을 빼앗긴 거예요.

`state`에는 항상 일반 VR 세션 상태를 비트로 알리는 `state.SessionState` 필드도 들어 있어요. +1은 우리 렌더링이 HMD로 간다는 뜻, 즉 우리가 HMD를 제어하고 있다는 뜻이에요. 이것이 없으면 지금 건강·안전 경고가 표시돼 확인을 기다리고 있거나, Oculus GUI 애플리케이션이 제어하고 있을 수 있어요. +2는 HMD가 있고 활성화돼 있다는 뜻이에요. +4는 HMD가 사용자의 머리에 착용돼 있다는 뜻이에요. Rift CV1은 머리에 없으면 꺼지거나 빈 화면이 돼요. +8은 DisplayLost 상태로, 어떤 하드웨어/소프트웨어 오작동이 있어 여기서 회복하려면 이 Psychtoolbox 세션을 완전히 종료해야 해요. +16은 ShouldQuit로, 사용자 인터페이스/사용자가 이 세션을 자발적으로 종료하라고 요청해요. +32는 ShouldRecenter로, 사용자 인터페이스가 트래킹 원점을 다시 맞추거나 재보정하라고 요청해요.

`reqmask` 기본값은 1이며 다음 값들을 더할 수 있어요. +1은 장면 렌더링에 OpenGL GL_MODELVIEW 행렬로 직접 쓸 수 있는 왼쪽·오른쪽 "눈 카메라" 행렬을 반환해요. 왼쪽 눈과 오른쪽 눈의 4x4 행렬이 `state.modelView{1}`과 `{2}`에 들어 있어요. 또 세계 기준 프레임에 대한 "눈 카메라"의 위치와 방향을 설명하는 위치·방향 4x4 카메라 뷰 행렬을 반환해요. 이는 `state.modelView{}`의 역행렬이에요. 이 행렬은 Horde3D 3D 엔진으로 복잡한 3D 장면을 렌더링할 카메라를 정의하는 데 직접 쓸 수 있어요. 왼쪽 눈과 오른쪽 눈 행렬이 `state.cameraView{1}`과 `state.cameraView{2}`에 들어 있어요. 추가로 트래킹/예측한 머리 자세가 `state.localHeadPoseMatrix`에 반환되고, `userTransformMatrix`를 적용한 뒤의 전역 머리 자세가 `state.globalHeadPoseMatrix`에 반환돼요. 이것이 카메라 변환 행렬을 계산하는 바탕이에요.

+2는 사용자의 트래킹한 왼쪽·오른쪽 손, 즉 왼쪽·오른쪽 Oculus 터치 컨트롤러가 있으면 그 트래킹 위치와 방향 행렬을 반환해요. `state.handStatus(1)`은 왼손 트래킹 상태로, 0은 트래킹 안 됨, 1은 방향 트래킹됨, 2는 위치 트래킹됨, 3은 방향과 위치 모두 트래킹됨이에요. `handStatus`가 0이면 뒤의 모든 정보는 유효하지 않아 의미 있게 쓸 수 없어요. `state.handStatus(2)`는 오른손 트래킹 상태예요. `state.localHandPoseMatrix{1}`은 방향이 정해진 왼손에 "안에"/"기준으로" 무언가를 렌더링할 적절한 GL_MODELVIEW 변환을 정의하도록 손 위치와 방향을 인코딩한 4x4 OpenGL 오른손 기준 프레임 행렬이에요. `state.localHandPoseMatrix{2}`는 오른손용으로 같아요. `state.globalHandPoseMatrix{1}`은 `userTransformMatrix * state.localHandPoseMatrix{1}`로, 전달한 `userTransformMatrix`로 변환한 왼손 자세예요. `state.globalHandPoseMatrix{2}`는 오른손용으로 같아요. `state.globalHandPoseInverseMatrix{1}`은 `globalHandPoseMatrix{1}`의 역행렬로, 왼손 자세를 기준으로 가상 객체의 충돌 검사/잡기에 써요. `state.globalHandPoseInverseMatrix{2}`는 오른손용으로 같아요.

원문은 뒤에 더 많은 플래그가 이어진다고 해요.
