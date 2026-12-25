# PsychOpenHMDVR('GetEyePose') — 한쪽 눈 스테레오 뷰 정보

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`eyePose = PsychOpenHMDVR('GetEyePose', hmd, renderPass [, userTransformMatrix][, targetTime]);`

머리 추적 데이터를 바탕으로 한쪽 눈 스테레오 뷰의 3D 스테레오 렌더링에 쓸 만한 정보를 담은 구조체 `eyePose`를 반환해요. 'PrepareRender' 함수와 본질적으로 같은 정보를 제공하지만 한쪽 눈만 대상이에요. 그래서 이 함수를 두 번, 각 렌더패스의 시작에서 렌더패스마다 한 번씩 호출해야 해요. 참고로 현재는 'PrepareRender' 위에 이 함수를 써도 이점이 없고 오버헤드만 늘며, 다른 드라이버와의 호환을 위해서만 있어요.

- `hmd` — 추적 데이터를 제공하고 렌더링된 내용을 표시용으로 받는 HMD의 핸들이에요.
- `renderPass` — 첫 번째 렌더패스(renderPass == 0) 정보를 반환할지 두 번째 렌더패스(renderPass == 1) 정보를 반환할지 정의해요. 첫 번째 렌더패스가 왼쪽 눈을 렌더링하고 두 번째가 오른쪽 눈을 렌더링할지, 그 반대일지는 드라이버가 정해요. 순서는 HMD 비디오 디스플레이의 속성, 구체적으로 비디오 주사(scanout) 순서에 달려 있어요. 오른쪽에서 왼쪽인지, 왼쪽에서 오른쪽인지, 위에서 아래인지에 따라 체감 지연을 줄이는 최적의 렌더패스 순서가 있어요.
- `targetTime` — 렌더링된 프레임이 표시될 것으로 예상되는 시각이에요. 드라이버가 이미지용 카메라·눈·머리 자세를 더 잘 예측하는 데 쓸 수 있어요. 값을 생략하면 구현에 따라 다르지만 일반적으로 좋은 결과를 준다고 알려진 목표 시각을 써요.
- `userTransformMatrix` — 선택적인 4x4 오른손 좌표계(RHS) 변환 행렬이에요. 카메라 변환처럼 머리 자세를 바탕으로 결과를 계산하기 전에, 추적된 머리 자세에 전역 변환으로 적용돼요. "가상 머리"와 그에 따른 가상 눈·카메라를 3D 장면 안에서 옮기는 데 쓸 수 있어, 관찰자 움직임이 헤드셋의 실제 추적 볼륨에 제한되지 않아요. 전형적인 `userTransformMatrix`는 관찰자를 공간의 3D 위치에 놓고 전역 바라보는 방향, 즉 헤딩 각도·요(yaw) 방향·3D 공간의 y축 회전을 정의하는 이동과 회전의 결합 행렬이에요. 머리 자세 추적 결과는 이 전역 변환을 기준으로 동작해요. 생략하면 단위 변환이 기본값이라 아무것도 하지 않아요.

구조체 `eyePose`의 반환값은 다음과 같아요.

- `eyeIndex` — 이 정보가 적용되는 눈이에요. 0 = 왼쪽 눈, 1 = 오른쪽 눈이에요. `eyeIndex`를 `Screen('SelectStereoDrawBuffer', win, eyeIndex)`에 넘겨 올바른 눈 대상 렌더 버퍼를 고를 수 있어요.
- `modelView` — 장면 렌더링용 OpenGL GL_MODELVIEW 행렬로 바로 쓸 수 있는 4x4 RHS OpenGL 행렬이에요.
- `cameraView` — 세계 기준 프레임에 대한 "눈 카메라"의 위치와 방향을 설명하는 4x4 RHS 카메라 행렬이에요. `eyePose.modelView`의 역행렬이에요. 이 행렬은 Horde3D 3D 엔진이나 역행렬이 아닌 절대 카메라 자세를 원하는 다른 엔진으로 복잡한 3D 장면을 렌더링하는 카메라를 정의하는 데 바로 쓸 수 있어요.
- 추가로 추적·예측된 머리 자세가 `eyePose.localHeadPoseMatrix`에, `userTransformMatrix`를 적용한 뒤의 전역 머리 자세가 `eyePose.globalHeadPoseMatrix`에 반환돼요. 이것이 카메라 변환 행렬 계산의 바탕이에요.
