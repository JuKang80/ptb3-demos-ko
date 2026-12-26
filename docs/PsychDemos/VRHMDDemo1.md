# VRHMDDemo1 — VR 헤드셋 3D 스테레오 표시 데모

- 원문: https://psychtoolbox.org/docs/VRHMDDemo1
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

MOGL OpenGL로 VR 헤드셋에 3D 스테레오 표시를 보여 줘요. Psychtoolbox PsychVRHMD() 드라이버로 가상현실 헤드마운트 디스플레이(HMD)에 입체 렌더링된 3D 장면을 표시하는 방법을 보여 주는 데모예요. HMD 위치와 방향은 헤드 트래킹으로 추적되고, 추적된 머리 자세로 관찰자를 3D 장면 안에 위치시켜요. 이 경우 "Happy teapot land"예요. 당연히 지원되는 HMD 중 하나가 컴퓨터에 연결돼 있어야만 동작해요.

사용법: `VRHMDDemo1([multiSample=4][, fountain=1][, checkerboard=0][, gpumeasure=0][, debugView=0][, doSeparateEyeRender]);`

선택 파라미터예요. `multiSample`을 0이 아닌 값으로 설정하면 멀티샘플 안티앨리어싱이 켜져요. 품질은 높일 수 있지만 GPU 부하도 늘어요. `fountain`을 1로 설정하면 주전자 주둥이에서 입자 분수도 뿜어져요. 더 보기 좋지만 GPU 부하가 더 커요. `checkerboard`를 1로 설정하면 일반 주전자 대신 체커보드 텍스처를 보여 줘요.

`gpumeasure`를 1로 설정하면 Screen 내장 함수로 VR 이미지 후처리에 쓴 GPU 시간을 측정해요. 실제 3D 렌더링은 제외돼서 Screen('BeginOpenGL')과 Screen('EndOpenGL') 사이에 쓴 시간은 측정되지 않아요. 일부 VR 런타임은 자체 내장 측정 메커니즘과 충돌해 gpumeasure에 문제가 있어 오류나 오류 메시지를 일으킬 수 있어요. 예를 들어 2022년 12월 기준 주요 문제 사례는 SteamVR OpenXR 런타임으로, 콘솔에 OpenGL 오류 메시지를 쏟아 내요. 이유는 알 수 없지만 몇 시간 작업으로도 해결되지 않았다고 해요.

`debugView`를 1로 설정하면 VR 콘텐츠를 Psychtoolbox 온스크린 창에도 표시해요. 성능에 영향을 줄 수 있어요.

`doSeparateEyeRender`를 1로 설정하면 HMD 드라이버가 권하는 최적화 순서로 눈별 렌더 패스를 수행하고 각 렌더 패스 중 눈별 카메라 행렬을 개별 조회해 헤드 트래킹 예측 정확도를 최적화해요. 0으로 설정하면 양눈 동시 렌더링용 행렬을 조회하고 최적화되지 않았을 수 있는 순서로 렌더링해요. 후자가 조금 더 단순하지만 정확도가 떨어져 움직임 아티팩트가 더 생길 수 있어요. 설정을 생략하면 하위 HMD 드라이버에 최적값을 물어봐요. 현대 VR 런타임 중 어느 것도 doSeparateEyeRender 설정 1을 의미 있게 지원하지 않는다고 해요. 오래전에 사라진 원래 OculusVR v0.5 런타임이 구형 Oculus Rift DK1과 DK2에서 품질 향상을 위해 지원했을 뿐이에요. 따라서 현대 시스템에서는 올바른 설정이 항상 0이며 기본으로 선택돼요.

아무 키나 누르면 데모가 끝나요. 끝에는 각 프레임에 GPU 처리 시간이 몇 밀리초 필요했는지 보여 주는 타이밍 차트를 그려요. 다만 이 결과는 버그 많은 OSX 운영체제에서는 종종 틀리다고 해요.

마우스 좌우는 전역 카메라 좌우 이동, 마우스 상하는 전역 카메라 상하 이동이에요. 마우스 상하에 왼쪽 마우스 버튼을 누르면 전역 카메라 전후 이동이에요. 마우스 좌우에 가운데나 오른쪽 버튼을 누르면 보는 방향(heading)을 바꿔요.

파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/VRHMDDemo1.m`이에요.

[역주] 원문의 "gpu" 소문자 표기와 "buggy OSX" 표기는 원문 표기로 보여요.
