# PsychOpenHMDVRCore('GetEyePose') — 눈 포즈 벡터 조회

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVRCore-GetEyePose
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[eyePose, eyeIndex, glModelviewMatrix] = PsychOpenHMDVRCore('GetEyePose', openhmdPtr, renderPass);`

OpenHMD 장치 `openhmdPtr`에서 한쪽 눈의 현재 예측 포즈 벡터를 반환해요.

주의: 2017년 8월 기준으로 이 함수는 최적화된 예측 포즈를 제공하지 않고 하위 호환용으로만 있어요. OpenHMD가 눈별 트래킹 정보를 제공하지 않기 때문이에요.

- `renderPass` — 데이터를 제공할 뷰 렌더링 패스예요. 0 = 첫 번째 패스, 1 = 두 번째 패스예요.

### 반환 인자

- `eyePose` — 요청한 renderPass에 해당하는 눈의 위치와 방향을 정하는 벡터예요. `eyePose = [posX, posY, posZ, rotX, rotY, rotZ, rotW]`예요.
- `eyeIndex` — 렌더링해야 할 눈의 인덱스예요. 왼쪽 눈은 0, 오른쪽 눈은 1이고, 예를 들어 `Screen('SelectStereoDrawBuffer', window, eyeIndex)`로 대상 렌더 뷰를 고르는 데 쓸 수 있어요.
- `glModelviewMatrix` — OpenHMD가 트래킹 데이터로 계산한 OpenGL 모델뷰 행렬이에요.

첫 번째·두 번째 renderPass에 어느 eyeIndex가 대응하는지, 즉 왼쪽 눈을 먼저 렌더링할지 오른쪽 눈을 먼저 렌더링할지는 HMD 디스플레이 패널의 시각 스캔 순서(위에서 아래인지, 왼쪽에서 오른쪽인지, 오른쪽에서 왼쪽인지)에 따라 달라져요. 이 함수는 그 최적화된 대응을 제공해요. 눈의 렌더링 설정 파라미터를 이 함수로 조회하면 렌더링 정확도를 조금 높일 수 있지만, 사용자 코드가 더 복잡해져요.
