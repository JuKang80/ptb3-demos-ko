# PsychOculusVR('AutoSetupHMD') — Oculus HMD 자동 설정

- 원문: https://psychtoolbox.org/docs/PsychOculusVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`hmd = PsychOculusVR('AutoSetupHMD' [, basicTask='Tracked3DVR'][, basicRequirements][, basicQuality=0][, deviceIndex]);`

Oculus HMD를 열어 좋은 기본 렌더링·표시 파라미터로 설정하고, HMD에 제대로 표시하도록 Psychtoolbox 이미징 파이프라인을 설정하는 PsychImaging('AddTask', …) 줄을 생성해요. HMD에 표시하는 온스크린 창이 닫히면 장치 연결도 자동으로 닫혀요. 성공하면 HMD 핸들 `hmd`를 반환해요.

기본적으로 처음 감지된 HMD를 쓰고, 연결된 VR HMD가 없으면 기본 테스트·디버깅용 에뮬레이션·시뮬레이션 HMD를 열어요. 선택 인자 `deviceIndex`로 특정 HMD를 고를 수 있어요.

`basicTask`는 구현할 작업 종류예요. 기본값 'Tracked3DVR'은 헤드 모션 트래킹이 이끄는 입체 3D 렌더링으로, 3D 가상 세계에서 몰입 경험을 주는 방식이에요. 'Stereoscopic'은 헤드 트래킹 없는 입체 자극 표시, 'Monoscopic'은 HMD를 일반 디스플레이 모니터처럼 쓰는 단안 자극 표시예요.

`basicRequirements`는 작업의 기본 요구사항으로, 아래 문자열들을 하나의 문자열로 결합할 수 있어요.

- 'LowPersistence': 망막에 닿는 시각 이미지 노출 시간을 짧게 유지하려 해요(홀드형 대신 펄스형 디스플레이 근사). Rift DK1에는 효과가 없고, Rift DK2에서는 OLED 디스플레이 패널의 저잔상 스캔을 켜 각 픽셀을 비디오 주사율(refresh rate) 주기의 일부만 켜요.
- 'ForceSize=widthxheight': 런타임이 권하는 값을 덮어쓰고 자극 이미지 버퍼 크기를 픽셀로 강제해요(예: 'ForceSize=2200x1200'은 너비 2200픽셀, 높이 1200픽셀). 기본적으로 드라이버는 Rift DK1·DK2 디스플레이 장치에 좋은 품질 값을 고르며, SetupRenderingParameters의 선택 인자 'pixelsPerDisplay'로 품질과 성능 절충을 바꿀 수 있어요. 지정값은 하드웨어와 드라이버 조합이 지원하는 최대값으로 제한돼요.
- 'PerEyeFOV': basicTask가 'Monoscopic'이나 'Stereoscopic'이어도 눈별 개별·비대칭 시야각 사용을 요청해요. 더 넓은 시야각을 얻을 수 있지만, 눈마다 다른 비대칭 시야각에 맞춰 눈별 3D 투영 행렬을 고르는 등 사용자 코드가 적응해야 해요.
- 'FastResponse': 최소 지연과 빠른 픽셀 전환으로 이미지를 바꾸려 해요. Oculus Rift DK1·DK2에서 OLED 패널 오버드라이브 처리를 켜는데, 이는 비교적 비싼 후처리 단계예요.
- 'TimingSupport': 고정밀·고신뢰 타이밍으로 제시해요. 이 드라이버는 Linux X11 멀티 X-Screen 구성에서 전용 X-Screen으로 Rift DK1·DK2 HMD에 제시하면 항상 고정밀 타이밍과 타임스탬핑을 써요. 그래도 지정하면 내장 하드웨어 기능을 활용한 Rift DK2 추가 최적화가 켜져요.
- 'TimeWarp': 스캔아웃 시점의 눈 자세 예측으로 눈별 2D 이미지 타임워핑을 켜요. 주로 헤드 트래킹 3D 렌더링에서 의미가 있어요. basicQuality에 따라 더 싸거나 더 비싼 절차를 써요.

`basicQuality`는 품질과 필요한 연산량의 기본 절충을 정해요. 0은 최저 품질·최저 성능 요구, 1은 최대 품질·최대 연산 부하예요. 0과 1 사이 값은 품질과 성능 절충을 바꿔요.

[역주] 원문에 "automaticaly", "recommmended" 오타가 있고, ForceSize 설명의 SetupRenderingParameters 링크가 PsychOpenXR로 걸려 있어요. PsychOculusVR 쪽 명령을 가리키려던 것인지는 미확인이에요.
