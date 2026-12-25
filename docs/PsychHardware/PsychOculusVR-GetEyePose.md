# PsychOculusVR('GetEyePose') — 한쪽 눈 자세

- 원문: https://psychtoolbox.org/docs/PsychOculusVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`eyePose = PsychOculusVR('GetEyePose', hmd, renderPass [, userTransformMatrix][, targetTime]);`

헤드 트래킹 데이터를 바탕으로 한쪽 눈의 입체 뷰 렌더링에 쓸 정보를 담은 구조체 `eyePose`를 반환해요. `PrepareRender`와 본질적으로 같은 정보를 한쪽 눈만 제공하므로, 각 렌더 패스 시작 시 두 번(패스마다 한 번) 호출해야 해요. `hmd`는 트래킹 데이터를 주고 렌더링 결과를 표시할 HMD 핸들이에요. `renderPass`는 첫 번째 패스(0)인지 두 번째 패스(1)인지를 정해요. 첫 패스가 왼쪽 눈인지 오른쪽 눈인지는 드라이버가 HMD 비디오 디스플레이의 스캔아웃 순서(오른쪽에서 왼쪽, 왼쪽에서 오른쪽, 위에서 아래)에 따라 지각 지연을 줄이는 최적 순서로 결정해요. `targetTime`은 프레임이 표시될 것으로 예상되는 시각으로 자세 예측에 쓰일 수 있고, 생략하면 구현에 따라 정해지지만 대체로 좋은 값을 써요. `userTransformMatrix`는 선택적인 4x4 오른손 좌표계(RHS) 변환 행렬로 트래킹된 머리 자세에 전역 변환으로 적용되며, 가상 머리와 눈·카메라를 옮겨 관찰자 움직임이 실제 트래킹 볼륨에 제한되지 않게 해요. 전형적으로는 위치와 전역 시선 방향을 정하는 이동+회전 결합 행렬이고, 생략하면 단위 변환이라 아무 일도 하지 않아요.

반환 구조체 필드는 다음과 같아요. `eyeIndex`는 이 정보가 적용되는 눈으로 0=왼쪽, 1=오른쪽이며, `Screen('SelectStereoDrawBuffer', win, eyeIndex)`에 넘겨 알맞은 눈 대상 렌더 버퍼를 고를 수 있어요. `modelView`는 장면 렌더링에 OpenGL `GL_MODELVIEW` 행렬로 바로 쓸 수 있는 4x4 RHS 행렬이에요. `cameraView`는 월드 기준 좌표계에 대한 눈 카메라 위치·방향을 나타내는 4x4 RHS 카메라 행렬로 `eyePose.modelView`의 역행렬이며, Horde3D나 절대 카메라 자세를 원하는 엔진에서 바로 쓸 수 있어요. 트래킹·예측된 머리 자세는 `eyePose.localHeadPoseMatrix`에, `userTransformMatrix` 적용 후 전역 머리 자세는 `eyePose.globalHeadPoseMatrix`에 들어가며 후자가 카메라 변환 행렬 계산의 바탕이에요.

[역주] 원문 반환값 절 제목의 구조체 이름 표기가 깨져 있어요.
