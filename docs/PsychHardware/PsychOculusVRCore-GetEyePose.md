# PsychOculusVRCore('GetEyePose') — 눈 포즈 조회

- 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-GetEyePose
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[eyePose, eyeIndex] = PsychOculusVRCore('GetEyePose', oculusPtr, renderPass);`

Oculus 장치 `oculusPtr`에서 한쪽 눈의 현재 예측 포즈 벡터를 반환해요.

- `renderPass` — 데이터를 제공할 뷰 렌더 패스예요. 0은 첫 번째 패스, 1은 두 번째 패스예요.
- `eyePose` — 요청한 renderPass에 해당하는 눈의 위치와 방향을 정하는 벡터로, `[posX, posY, posZ, rotX, rotY, rotZ, rotW]`예요.
- `eyeIndex` — 렌더링해야 할 눈의 인덱스로, 0은 왼쪽 눈, 1은 오른쪽 눈이에요. 예를 들어 `Screen('SelectStereoDrawBuffer', window, eyeIndex)`로 대상 렌더 뷰를 고를 때 쓸 수 있어요.

어느 eyeIndex가 첫 번째·두 번째 renderPass에 해당하는지, 즉 왼쪽 눈을 먼저 그릴지 오른쪽 눈을 먼저 그릴지는 HMD 디스플레이 패널의 시각 스캔 순서(위에서 아래인지, 왼쪽에서 오른쪽인지, 오른쪽에서 왼쪽인지)에 따라 달라져요. 이 함수는 그 최적화된 대응을 제공해요. 눈의 렌더 설정 파라미터를 이 함수로 조회하면 렌더링 정확도를 조금 높일 수 있지만 사용자 코드가 더 복잡해져요. 더 간단한 방법을 원하면 이 함수를 생략하고 StartRender가 양쪽 눈에 제공하는 eyePose를 쓰면 돼요.

[역주] 원문은 "usercode"로 붙여 쓰고 "the eyePose's"로 소유격 표기를 썼어요. 각각 user code와 eyePoses의 뜻으로 읽어 번역했어요.

같이 보기: StartRender
