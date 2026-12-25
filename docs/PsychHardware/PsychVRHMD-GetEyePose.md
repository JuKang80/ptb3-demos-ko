# PsychVRHMD('GetEyePose') — 한쪽 눈 스테레오 뷰 렌더링 정보 반환

- 원문: https://psychtoolbox.org/docs/PsychVRHMD
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`eyePose = PsychVRHMD('GetEyePose', hmd, renderPass [, userTransformMatrix][, targetTime]);`

헤드 트래킹 데이터를 바탕으로 한쪽 눈의 스테레오 뷰를 3D 렌더링하는 데 유용한 정보를 구조체 `eyePose`로 반환해요. PrepareRender와 본질적으로 같은 정보를 한쪽 눈만 제공하므로, 각 렌더 패스 시작에 두 번(패스마다 한 번) 호출해야 해요.

주의할 점은 이 함수가 현대 지원 HMD에서는 의미 있거나 이로운 방식으로 구현돼 있지 않다는 거예요. 모든 지원 HMD에서 동작은 하지만 대부분 성능이나 VR 경험 품질 이점이 없고, 드라이버가 호환성을 위해 결과를 에뮬레이션·위조할 수 있어요. 현재는 Oculus Rift DK1·DK2용 원래 드라이버만 이점을 줄 수 있게 지원하고, 최근 Oculus HMD용 현대 드라이버를 포함해 다른 드라이버는 그렇지 않아요. GetInfo가 `info.separateEyePosesSupported == 1`을 반환하면 이점이 기대되고, 0이면 PrepareRender 데이터가 더 낮은 계산 비용으로 같은 품질을 제공해요.

`hmd`는 트래킹 데이터를 제공하고 렌더링 내용을 표시할 HMD 핸들이에요. `renderPass`는 1번째 패스(0)인지 2번째 패스(1)인지 정해요. 1번째 패스가 왼쪽 눈인지 오른쪽 눈인지는 드라이버가 정하며, HMD 비디오 스캔아웃 순서(오른쪽→왼쪽, 왼쪽→오른쪽, 위→아래)에 따라 지각 지연을 최소화하는 최적 순서가 달라져요.

`targetTime`은 렌더링 프레임이 표시될 것으로 예상되는 시각으로 자세 예측에 쓰일 수 있고, 생략하면 구현마다 다르지만 대체로 좋은 값을 써요. `userTransformMatrix`는 선택적인 4x4 우측 좌표계(RHS) 변환 행렬로 트래킹된 머리 자세에 전역 변환으로 적용돼요. 가상 머리·눈·카메라를 3D 장면에서 옮겨 관찰자 움직임이 헤드셋 트래킹 공간에 제한되지 않게 할 수 있고, 생략하면 단위 변환이에요.

반환 구조체 `eyePose`에는 `eyeIndex`(0=왼쪽 눈, 1=오른쪽 눈, `Screen('SelectStereoDrawBuffer', win, eyeIndex)`에 넘겨 적절한 눈 렌더 버퍼 선택), `modelView`(OpenGL GL_MODELVIEW로 바로 쓸 수 있는 4x4 RHS 행렬), `cameraView`(세계 기준 좌표계에 대한 눈 카메라 위치·방향을 나타내는 4x4 RHS 행렬, modelView의 역행렬)가 들어요.
