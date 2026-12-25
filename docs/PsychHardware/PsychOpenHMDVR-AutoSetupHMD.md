# PsychOpenHMDVR('AutoSetupHMD') — HMD 자동 설정

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`hmd = PsychOpenHMDVR('AutoSetupHMD' [, basicTask='Tracked3DVR'][, basicRequirements][, basicQuality=0][, deviceIndex]);`

OpenHMD가 지원하는 HMD를 열고 좋은 기본 렌더링·표시 파라미터로 설정한 뒤, HMD에 제대로 표시되도록 Psychtoolbox 이미징 파이프라인을 설정하는 `PsychImaging('AddTask', …)` 줄을 생성해요. HMD에 표시하는 온스크린 창이 닫히면 장치 연결도 자동 종료돼요. 성공하면 HMD 핸들 `hmd`를 반환해요.

기본적으로 처음 감지된 HMD를 쓰고, 연결된 VR HMD가 없으면 기본 테스트·디버깅용으로 에뮬레이션·시뮬레이션된 HMD를 열어요. 선택 인자 `deviceIndex`로 특정 HMD를 고를 수 있어요.

`basicTask` 기본값 'Tracked3DVR'은 머리 움직임 트래킹으로 구동되는 입체 3D 렌더링이에요. 'Stereoscopic'은 헤드 트래킹 없는 입체 자극 표시, 'Monoscopic'은 HMD를 특수한 표준 모니터처럼 쓰는 단안 자극 표시예요. 원문은 Oculus Rift DK2에 단안 표시용 특수 비디오 모드가 있어 1080x948@120 Hz로 설정하면 양쪽 눈에 동일한 단안 이미지만 표시되지만 주사율(refresh rate)은 120 Hz가 되므로, DK2를 고속 120 Hz 모니터처럼 (남)용할 수 있다고 적어요.

`basicRequirements`는 한 문자열로 합칠 수 있는 키워드예요. 'LowPersistence'는 가능하면 망막 위 시각 이미지 노출 시간을 짧게 유지해 홀드형이 아닌 펄스형 디스플레이에 가깝게 하려는 요청인데, 현재 이 드라이버와 지원 장치에서는 효과가 없어요. 'ForceSize=widthxheight'는 런타임 권장값을 덮어써 자극 이미지 버퍼 크기를 픽셀 단위로 고정해요. 예를 들어 'ForceSize=2200x1200'은 너비 2200픽셀, 높이 1200픽셀 버퍼예요. 기본적으로 드라이버가 장치에 좋은 품질을 주는 값을 고르고, 지정값은 하드웨어와 드라이버 조합이 지원하는 최대값으로 제한돼요. 'PerEyeFOV'는 'Monoscopic'이나 'Stereoscopic'에서도 눈별 개별·비대칭 시야각 사용을 요청해요. 시야가 넓어지지만 사용자 코드가 눈마다 적절한 3D 투영 행렬을 고르는 등 서로 다른 비대칭 시야각에 맞춰야 해요.

'FastResponse'는 최소 지연과 빠른 픽셀 전환으로 이미지를 바꾸려는 요청인데 현재 이 드라이버에서는 아무 동작도 하지 않아요. 'TimingSupport'는 고정밀·고신뢰 제시 타이밍 요청인데, 원문은 Linux X11의 멀티 X-Screen 구성에서 전용 X-Screen으로 HMD에 제시하는 한 이 드라이버가 항상 고정밀 타이밍과 타임스탬프를 쓰므로 딱히 필요하지 않다고 해요. 'TimeWarp'는 스캔아웃 시점 눈 포즈 예측으로 눈별 이미지 2D 타임워핑을 켜는 요청으로, 주로 헤드 트래킹 3D 렌더링에서 의미가 있고 `basicQuality`에 따라 저렴하거나 비싼 절차를 쓰지만 현재 이 드라이버에서는 아무 동작도 하지 않아요.

`basicQuality`는 품질과 필요한 연산 능력의 절충이에요. 0은 최저 품질·최저 성능 요구, 1은 최대 품질·최대 연산 부하이고, 0과 1 사이 값으로 절충을 바꿔요.

[역주] 원문에 "recommmended" 표기가 있어요. 또 'ForceSize' 설명에서 pixelsPerDisplay 위치를 PsychOpenXR('SetupRenderingParameters')로 적은 부분은 복사 오류로 보여요.
