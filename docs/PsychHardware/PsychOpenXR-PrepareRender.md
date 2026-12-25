# PsychOpenXR('PrepareRender') — 새 스테레오 프레임 렌더링 시작과 트래킹 상태 반환

- 원문: https://psychtoolbox.org/docs/PsychOpenXR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`state = PsychOpenXR('PrepareRender', hmd [, userTransformMatrix][, reqmask=1][, targetTime]);`

새 3D 렌더링 스테레오 프레임의 렌더링 사이클 시작을 표시해요. 헤드 트래킹 데이터를 바탕으로 3D 입체 장면 렌더링에 유용한 정보가 담긴 구조체 `state`를 반환해요.

- `hmd`는 트래킹 데이터를 제공하고 렌더링된 콘텐츠를 표시받는 장치 핸들이에요.
- `reqmask`는 `state`에 어떤 정보를 담아 반환할지 정해요. 일부 정보는 계산 비용이 크므로 실제로 필요한 것만 요청하세요. 기본값은 1이에요.
- `targetTime`은 렌더링된 프레임이 표시될 것으로 예상되는 시간이에요. 드라이버가 카메라·눈·머리 포즈 예측을 더 잘하는 데 쓸 수 있어요. 생략하면 구현에 따라 정해지지만 대체로 좋은 결과를 주는 값, 예를 들어 다음 비디오 프레임 스캔아웃의 중간 지점을 써요.
- `userTransformMatrix`는 선택적인 4x4 오른손 좌표계(RHS) 변환 행렬이에요. 트래킹된 머리 포즈에 전역 변환으로 적용된 뒤 카메라 변환 같은 머리 포즈 기반 결과가 계산돼요. "가상 머리"와 가상 눈·카메라를 3D 장면 안에서 옮겨 관찰자 움직임이 헤드셋의 실제 트래킹 볼륨에 제한되지 않게 할 수 있어요. 전형적으로는 관찰자를 3D 공간의 한 위치에 놓고 전역 바라보는 방향, 즉 헤딩 각도·요(yaw) 방향·3D 공간 y축 회전을 정하는 이동·회전 결합 행렬이에요. 헤드 포즈 트래킹 결과는 이 전역 변환을 기준으로 동작해요. 생략하면 단위 변환이 기본값이라 아무 동작도 하지 않아요.

`state`에는 항상 `state.tracked` 필드가 있고, 그 비트가 이 프레임의 헤드 트래킹 상태를 알려요. +1 플래그는 머리 방향이 트래킹됨을, +2 플래그는 Oculus Rift DK2나 Rift CV1 카메라 같은 절대 위치 트래커로 머리 위치가 트래킹됨을 뜻해요. +128 플래그는 장치가 실제로 피험자 머리에 착용돼 우리 시각 콘텐츠를 표시 중임을 뜻해요. 이 플래그가 없으면 장치가 꺼져 화면이 비고 어둡거나, 다른 애플리케이션에 접근 권한을 잃은 거예요.

`state`에는 항상 `state.SessionState` 필드도 있고, 그 비트가 일반적인 VR 세션 상태를 알려요.

- +1 = 우리 렌더링이 장치로 가요. 즉 우리가 장치를 제어해요. 이게 없으면 건강·안전 경고가 표시돼 확인을 기다리는 중이거나 OpenXR GUI 애플리케이션이 제어 중일 수 있어요.
- +2 = 장치가 존재하고 활성 상태예요.
- +4 = 장치가 사용자 머리에 착용돼 있어요. Rift CV1은 머리에 없으면 꺼지거나 화면이 비어요.
- +8 = DisplayLost 상태예요. 하드웨어·소프트웨어 오작동으로, 복구하려면 이 Psychtoolbox 세션을 완전히 종료해야 해요.
- +16 = ShouldQuit. 사용자 인터페이스나 사용자가 세션을 자발적으로 종료하라고 요청해요.
- +32 = ShouldRecenter. 사용자 인터페이스가 트래킹 원점을 다시 맞추거나 재보정하라고 요청해요.

## reqmask 값 (더해서 조합)

### +1 — 눈 카메라 행렬

왼쪽·오른쪽 "눈 카메라" 행렬을 반환해요. 장면 렌더링용 OpenGL GL_MODELVIEW 행렬로 바로 쓸 수 있고, 왼쪽·오른쪽 눈의 4x4 행렬은 `state.modelView{1}`과 `{2}`에 들어 있어요.

월드 기준 프레임에 대한 "눈 카메라"의 위치와 방향을 설명하는 위치·방향 4x4 카메라 뷰 행렬도 반환해요. `state.modelView{}`의 역행렬이에요. Horde3D 3D 엔진으로 복잡한 3D 장면을 렌더링할 때 카메라를 정의하는 데 바로 쓸 수 있고, 왼쪽·오른쪽 눈 행렬은 `state.cameraView{1}`과 `state.cameraView{2}`에 들어 있어요.

추가로 트래킹·예측된 머리 포즈는 `state.localHeadPoseMatrix`에, `userTransformMatrix` 적용 후 전역 머리 포즈는 `state.globalHeadPoseMatrix`에 반환돼요. 후자가 카메라 변환 행렬 계산의 기준이에요.

### +2 — 손·컨트롤러 행렬

트래킹된 사용자 왼쪽·오른쪽 손, 즉 왼쪽·오른쪽 XR 입력 컨트롤러의 트래킹 위치·방향 행렬을 반환해요(있는 경우).

- `state.handStatus(1)`은 왼쪽 손 트래킹 상태예요. 0=트래킹 안 됨, 1=방향 트래킹, 2=위치 트래킹, 3=방향과 위치 트래킹이에요. handStatus가 0이면 뒤의 정보는 모두 무효라 의미 있게 쓸 수 없어요.
- `state.handStatus(2)`는 오른쪽 손 트래킹 상태예요.
- `state.localHandPoseMatrix{1}`은 방향이 정해진 왼쪽 손 "안으로/기준으로" 무언가를 렌더링할 적절한 GL_MODELVIEW 변환을 정의하도록 손 위치·방향이 인코딩된 4x4 OpenGL 오른손 기준 프레임 행렬이에요. `{2}`는 오른쪽 손이에요.
- `state.globalHandPoseMatrix{1}`은 `userTransformMatrix * state.localHandPoseMatrix{1}`로, 전달된 userTransformMatrix로 변환된 왼쪽 손 포즈예요. `{2}`는 오른쪽 손이에요.
- `state.globalHandPoseInverseMatrix{1}`은 globalHandPoseMatrix{1}의 역행렬로, 왼쪽 손 포즈 기준 가상 객체 충돌 검사·잡기에 써요. `{2}`는 오른쪽 손이에요.

### +4 — 시선 정보

내장 아이트래킹 하드웨어가 있는 장치에서 가장 최근 시선 정보를 반환해요. 반환 정보는 최신 측정 시선 데이터일 수도 있고, 실제 이전 측정 시선에서 보간·외삽으로 계산한 지정 `targetTime`의 예측 시선 정보일 수도 있어요. 이는 시스템의 시선 트래커 구현에 따라 달라요. 보고된 시선 샘플 타임스탬프가 제공된 `targetTime`과 같으면, 보고된 시선이 직접 하드웨어 측정 샘플이 아니라 예측 시선일 수 있다는 한 가지 단서예요.

시선 트래킹이 지원·활성화·요청된 경우 다음 필드가 `state` 구조체의 필수 부분이에요.

- `state.gazeRaw`는 새 시선 트래킹 데이터가 없으면 빈 [] 변수를 반환해요. 그 외에는 실제 사용된 시선 트래킹 API와 구현에 따라 형식이 달라지는 변수예요. 벡터, 구조체, 구조체 배열 등일 수 있어요. 형식은 하위 호환을 전혀 고려하지 않고 예고 없이 바뀔 수 있어 주로 PTB 개발자 디버깅이나 Psychtoolbox 내부 특수 용도에 유용하고, 일반 사용자 실험 스크립트가 의존해서는 안 돼요.
- 아래 변수들은 사용된 시선 트래킹 방식에 따라 길이가 달라지는 배열이에요. 각 배열 원소는 트래킹된 시선 하나의 속성을 나타내요. 최소한 가장 기본적인 시선 트래킹용으로 원소가 하나 있어요. 예를 들어 OpenXR 확장 XR_EXT_eye_gaze_interaction을 시선 트래킹에 쓰면 인덱스 1에 시선 벡터 하나만 보고해요. 왼쪽이나 오른쪽 눈의 단안 시선 샘플이거나, 양안 시선 트래커 데이터의 센서 융합으로 계산한 합성 "사이클롭스 눈" 시선 샘플이에요. 순수 양안 아이트래커에서는 원소가 2개일 수 있고 인덱스 1은 왼쪽 눈, 인덱스 2는 오른쪽 눈 데이터예요. 양안 트래커에서는 원소 3개 배열이 반환될 수도 있는데, 인덱스 1은 왼쪽 눈 데이터, 2는 오른쪽 눈 데이터, 3은 합성 "사이클롭스 눈" 데이터예요. 스크립트는 원소 1개, 2개, 3개 중 어떤 경우든 의미 있게 처리할 수 있게 작성하세요.
- `state.gazeStatus(i)`는 i번째 시선이 사용 불가(=0), 사용 가능(+1), 사용 가능하고 어느 정도 신뢰 가능(+2)인지를 알려주는 플래그예요. 3(=1+2) 이외의 값은 정말로 신뢰해서는 안 돼요. 값 1만 있으면 예를 들어 데이터가 보고됐지만 실제 측정 시선 샘플에 기반하지 않고 과거 유효 데이터에서 순전히 외삽·예측한 것일 수 있어요. 값 3도 고품질 데이터 보장까지는 아니고, 데이터가 실제로 측정된 시선 데이터이며 최소 품질 임계값을 통과했다는 뜻이에요.
- `state.gazeTime(i)`는 주어진 시선 정보가 유효한 시간의 타임스탬프이거나, 시선 트래커에서 유효한 타임스탬프를 얻을 수 없으면 NaN이에요. 사용된 시선 트래킹 방식에 따라 시선 트래커 하드웨어가 그 샘플을 획득한 하드웨어 타임스탬프를 가리키는 과거 시간일 수도 있고, 시선 데이터가 시선 움직임 예측·외삽이나 과거 시선 트래킹 데이터 이력 보간으로 계산된 과거 또는 가까운 미래 시간일 수도 있어요. OpenXR 내장 시선 트래킹 확장은 과거 트래킹 사이클의 최신 측정 시선 샘플을 보고하지 않는 경우가 많아요. 대신 사용자가 제공한 `targetTime`(또는 생략 시 다음 제시 VR/AR/MR/XR 자극 이미지의 예측 자극 시작 시점)을 받아 피험자가 어디를 볼지(가까운 미래 targetTime) 또는 어디를 봤는지(가까운 과거 targetTime) 예측하려 해요. 이런 예측의 경우 보고된 `state.gazeTime(i)`는 시선이 실제로 예측된 시간에 대응해요. 타임스탬프가 실제 측정 시선 시간을 가리키는지 예측 시간을 가리키는지, 측정 데이터를 보고하는 대신 예측·보간·외삽이 쓰일 수 있는지, 예측 방식이 지정·표준화되지 않았다는 점은 과학 연구 목적에 다소 위험해요. XR 애플리케이션용 대부분의 상용 시선 트래커는 과학 연구가 아니라 VR·AR 조작·탐색, 예를 들어 게임·엔터테인먼트 같은 인간-컴퓨터 상호작용 방식을 겨냥하기 때문에 안타깝게도 피할 수 없어요. 연구 패러다임에서 이를 감당하거나 알려진 적절한 속성의 하드웨어를 신중히 골라야 해요.

실제 시선 정보는 두 형식으로 제공돼요. 온스크린 창 픽셀 좌표의 2D 형식, 즉 이미지 어디를 봤는지와, 3D 시선 광선의 3D 형식, 즉 렌더링된 3D 장면 어디를 봤는지예요.

#### 2D — 온스크린 창 기준

- `state.gazePos{i}`는 Psychtoolbox 온스크린 창 좌표로 추정된 2D 사용자 시선 위치의 두 원소 [x,y] 벡터예요. 즉 사용자가 본 위치의 x,y 좌표예요. 단안 표시 모드에서는 VR/AR/MR HMD의 왼쪽·오른쪽 눈 디스플레이에 표시되는 공통 이미지의 2D 공간으로 사용자 시선 벡터를 매핑해요. 입체 2D 표시 모드나 헤드 트래킹이 있을 수 있는 완전 3D 원근 정확 렌더링 모드처럼 피험자 왼쪽·오른쪽 눈에 다른 이미지가 렌더링·표시되는 경우 인덱스 매핑은 다음과 같아요. `state.gazePos{1}`은 왼쪽 눈 이미지 버퍼, 즉 `Screen('SelectStereoDrawBuffer', win, 0);`로 선택되는 버퍼 기준이에요. `state.gazePos{2}`는 오른쪽 눈 이미지 버퍼(`Screen('SelectStereoDrawBuffer', win, 0);`)를 가리켜요. 잠재적 합성 "사이클롭스 눈" 시선의 `state.gazePos{3}`은 다시 왼쪽 눈 이미지 버퍼를 참조해요.

[역주] 원문은 오른쪽 눈 버퍼 선택도 `Screen('SelectStereoDrawBuffer', win, 0);`로 적어 왼쪽 눈과 같은 0이에요. 오른쪽 눈은 1일 가능성이 있지만 원문 그대로 번역했어요.

#### 3D — 3D 장면 기하 기준

- `state.gazeRayLocal{i}`는 HMD 고정 기준 프레임 안에서 피험자 시선 방향·시선을 인코딩해요. `state.gazeRayLocal{i}.gazeC`는 머리 고정 기준 프레임 원점에 대한 피험자 눈알 광학 중심 추정 위치를 나타내는 [x,y,z] 3D 벡터예요. `state.gazeRayLocal{i}.gazeD`는 머리 고정 x, y, z축의 시선 방향을 나타내는 [dx,dy,dz] 3D 벡터예요. gazeRayLocal 값은 "시선 광선"이라 할 수 있는 3D 직선 방정식을 정의해요. 0부터 무한대까지 모든 스칼라 값 t에 대해 p(t) = state.gazeRayLocal{i}.gazeC + t * state.gazeRayLocal{i}.gazeD가 머리 고정 기준 프레임에서 바라보는 방향·시선 벡터·광선을 따라가는 3D 점을 정의해요. 이런 직선 방정식 p(t)와 사용자 머리에 고정된 3D 렌더링 모드 장면 기하의 수학적 교차로 사용자가 3D 공간 어디를 보는지 알아낼 수 있어요.

헤드 트래킹 정보와 3D 렌더링용 state.modelView 행렬을 얻으려고 reqmask 플래그 +1도 설정하는 전형적인 3D 헤드 트래킹 VR/AR/MR 렌더링 시나리오에서는 같은 형식의 `state.gazeRayGlobal{i}`도 제공해요. 이 경우 HMD 헤드 트래킹 정보로 렌더링된 3D 장면에서 피험자 머리 위치·방향을 찾고 시선 광선을 그에 맞게 변환하므로, 렌더링된 3D 기하와 3D 직선 방정식 p(t) = state.gazeRayGlobal{i}.gazeC + t * state.gazeRayGlobal{i}.gazeD의 수학적 교차로 피험자가 머리를 움직이거나 걸어 다녀도 3D 월드에서 응시점을 찾을 수 있어요.

지원되는 일부 아이트래킹 구현은 각 시선 인덱스 i마다 다음 추가 선택 정보를 제공할 수 있어요. 주어진 구현에서 정보를 얻을 수 없으면 빈 벡터 []나 스칼라 값 NaN이 반환돼요.

- `state.gazeConfidence(i)`는 보고된 데이터가 신뢰 가능하고 정확한지를 시선 트래커가 얼마나 확신하는지 나타내는 신뢰도 스칼라 값이에요. 현재 모든 트래커에서 지원되지 않아 NaN을 반환해요.
- `state.gazeEyeOpening(i)`는 피험자 눈이 얼마나 열렸는지 나타내는 스칼라 값으로, 닫힘 0부터 완전히 열림 1까지 정규화 범위예요. 예를 들어 또 다른 신뢰도 척도나 눈 깜빡임 검출에 쓸 수 있어요. HTC Vive Pro Eye 같은 적합한 HTC HMD에서 HTC SRAnipal 시선 트래킹으로 i=1,2가 지원돼요.
- `state.gazeEyePupilDiameter(i)`는 피험자 동공의 추정 지름으로, 아마 밀리미터 단위예요. HTC Vive Pro Eye 같은 적합한 HTC HMD에서 HTC SRAnipal 시선 트래킹으로 i=1,2가 지원돼요.
- `state.gazeEyeConvergenceDistance`는 양안 시선 트래킹에서 눈 수렴 거리, 즉 응시점과 눈 사이 거리의 스칼라 추정치일 수 있어요. SRAnipal 아래 일부 HTC HMD에서 지원될 수 있지만 테스트된 HTC Vive Pro Eye에서 실제로 동작하는지는 확인되지 않았어요.

### +8 — 관절 손 트래킹

적합한 OpenXR 시스템에서 관절 손 트래킹 정보 반환을 요청해요.

반환 정보는 최신 측정 손·손가락 구성 데이터일 수도 있고, 실제 이전 트래킹 구성에서 보간·외삽으로 계산한 지정 `targetTime`의 예측 구성 정보일 수도 있어요. 이는 XR 시스템의 손 트래커 구현에 따라 달라요.

손 트래킹이 지원·활성화·요청된 경우 다음 필드가 반환 `state` 구조체의 필수 부분이에요.

`hand`는 트래킹된 손 id로 왼쪽 손 1, 오른쪽 손 2예요. `joint`는 특정 손가락이나 손 관절의 관절 id예요. 아래 정의된 26개 관절 목록을 상징 이름이나 숫자 인덱스로 보세요.

- `state.trackedHandStatus(hand)`는 주어진 hand가 트래킹되는지, 즉 포즈와 가능한 관절 구성이 적어도 부분적으로 알려졌는지예요. 0=아니요, 1=예예요.
- `state.trackedJoints(hand, joint)`는 주어진 joint가 트래킹되는지예요. 0=아니요, 1=예예요.
- `state.trackedJointsRadius(hand, joint)`는 주어진 joint의 추정 반지름(미터)이에요.
- `state.trackedJointsPosition(hand, 1:3, joint)`는 joint의 x, y, z 위치를 담은 3행 행렬이에요.
- `state.trackedJointsOrientationQuat(hand, 1:4, joint)`는 joint의 4성분 방향 쿼터니언이에요.
- `state.localJointPoseMatrix{hand}`는 관절 위치·방향을 설명하는 OpenGL 스타일 4x4 포즈 행렬의 3D 배열이에요. 형식은 (:,:,joint)이며 joint가 hand 손의 joint 관절용 4x4 행렬 슬라이스를 선택해요.
- `state.globalJointPoseMatrix{hand}`는 localJointPoseMatrix와 형식이 같지만, PsychVRHMD('PrepareRender', ...) 하위 함수에 사용자가 제공한 전역 userTransformMatrix 변환 행렬로 변환된 3D 배열이에요.

[역주] 원문은 이 PsychOpenXR 설명 안에서 변환 행렬을 전달한 대상을 PsychVRHMD('PrepareRender', ...)로 적어요. PsychOpenXR('PrepareRender', ...)의 오기일 수 있지만 원문 그대로 번역했어요.

사용 중인 손 트래커가 가리키기 움직임 보고(예: 편 검지)나 핀치 제스처, 즉 다른 손가락이 엄지에 닿는 검출을 지원하면 다음 3개 필드에 의미 있는 값이 정의돼요. 그렇지 않으면 aimPoseStatus는 0, pinchStrengths는 [-1,-1,-1,-1]이고 조준 포즈 행렬은 모두 0 행렬이에요.

- `state.aimPoseStatus(hand)`는 플래그 비트필드예요. 주어진 hand의 조준 포즈가 보고되는지, 신뢰도 면에서 상태가 어떤지, 손가락 핀치 제스처가 검출되는지를 나타내요. +1=조준 포즈 계산됨, +2=조준 포즈 유효, +4=검지-엄지 핀치, +8=중지-엄지 핀치, +16=약지-엄지 핀치, +32=새끼손가락-엄지 핀치예요.
- `state.pinchStrengths{hand}`는 핀치가 있다면 얼마나 강한지, 즉 손가락과 엄지 사이 핀치 제스처가 얼마나 완료됐고 정말 그 제스처일 가능성이 얼마나 되는지 추정하는 4원소 벡터예요. 값은 0~1 범위로 정규화돼 0="핀치 없음" 검출, 1="완전히 실행된 핀치" 검출이에요. 원소 1=검지-엄지, 2=중지-엄지, 3=약지-엄지, 4=새끼손가락-엄지예요.
- `state.localAimPoseMatrix{hand}`는 가리키기 제스처의 조준 방향 벡터를 인코딩하는 4x4 OpenGL 스타일 행렬이에요. 반환 변환 행렬의 z축이 측정·계산된 가리키는 방향을 가리켜요.
- `state.globalAimPoseMatrix{hand}`는 가리키기 제스처의 조준 방향 벡터를 인코딩하는 4x4 OpenGL 스타일 행렬이지만, PsychVRHMD('PrepareRender', ...) 하위 함수에 사용자가 제공한 전역 userTransformMatrix 변환 행렬로 변환됐어요.

[역주] 원문은 여기서도 변환 행렬을 전달한 대상을 PsychVRHMD('PrepareRender', ...)로 적어요.

다음 상수로 반환된 26개 손 관절 집합을 손가락·손 각 부분의 상징 이름으로 인덱싱할 수 있고, 각 상징 이름 뒤 숫자를 써도 돼요.

- OVR.XR_HAND_JOINT_PALM = 0 + 1
- OVR.XR_HAND_JOINT_WRIST = 1 + 1
- OVR.XR_HAND_JOINT_THUMB_METACARPAL = 2 + 1
- OVR.XR_HAND_JOINT_THUMB_PROXIMAL = 3 + 1
- OVR.XR_HAND_JOINT_THUMB_DISTAL = 4 + 1
- OVR.XR_HAND_JOINT_THUMB_TIP = 5 + 1
- OVR.XR_HAND_JOINT_INDEX_METACARPAL = 6 + 1
- OVR.XR_HAND_JOINT_INDEX_PROXIMAL = 7 + 1
- OVR.XR_HAND_JOINT_INDEX_INTERMEDIATE = 8 + 1
- OVR.XR_HAND_JOINT_INDEX_DISTAL = 9 + 1
- OVR.XR_HAND_JOINT_INDEX_TIP = 10 + 1
- OVR.XR_HAND_JOINT_MIDDLE_METACARPAL = 11 + 1
- OVR.XR_HAND_JOINT_MIDDLE_PROXIMAL = 12 + 1
- OVR.XR_HAND_JOINT_MIDDLE_INTERMEDIATE = 13 + 1
- OVR.XR_HAND_JOINT_MIDDLE_DISTAL = 14 + 1
- OVR.XR_HAND_JOINT_MIDDLE_TIP = 15 + 1
- OVR.XR_HAND_JOINT_RING_METACARPAL = 16 + 1
- OVR.XR_HAND_JOINT_RING_PROXIMAL = 17 + 1
- OVR.XR_HAND_JOINT_RING_INTERMEDIATE = 18 + 1
- OVR.XR_HAND_JOINT_RING_DISTAL = 19 + 1
- OVR.XR_HAND_JOINT_RING_TIP = 20 + 1
- OVR.XR_HAND_JOINT_LITTLE_METACARPAL = 21 + 1
- OVR.XR_HAND_JOINT_LITTLE_PROXIMAL = 22 + 1
- OVR.XR_HAND_JOINT_LITTLE_INTERMEDIATE = 23 + 1
- OVR.XR_HAND_JOINT_LITTLE_DISTAL = 24 + 1
- OVR.XR_HAND_JOINT_LITTLE_TIP = 25 + 1

원문은 "More flags to follow…"라고 해요.

[역주] 원문에 "date"(data), "treshold"(threshold), "Iow."(i.e.로 보임) 표기가 있어요.
