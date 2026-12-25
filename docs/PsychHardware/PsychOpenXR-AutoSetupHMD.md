# PsychOpenXR('AutoSetupHMD') — OpenXR 장치 자동 설정

- 원문: https://psychtoolbox.org/docs/PsychOpenXR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 중 핵심과 키워드 목록, Monado 타임스탬핑 해법의 단계별 절차는 요약, 단독 페이지 존재는 미확인)

`hmd = PsychOpenXR('AutoSetupHMD' [, basicTask='Tracked3DVR'][, basicRequirements][, basicQuality=0][, deviceIndex]);`

OpenXR 장치를 열어 좋은 기본 렌더링·표시 파라미터로 설정하고, Psychtoolbox 이미징 파이프라인을 장치에 맞게 설정하는 `PsychImaging('AddTask', ...)` 줄을 생성해요. 장치에 표시하는 온스크린 창이 닫히면 장치 연결도 자동으로 닫히고, 성공하면 장치 핸들 `hmd`를 반환해요. 기본으로는 처음 감지된 장치를 쓰고, 연결된 장치가 없으면 빈 [] 핸들을 반환해요. `deviceIndex`로 특정 장치를 고를 수 있지만 기계당 장치 하나만 지원돼서 앞으로나 쓸모가 있을 거라고 해요.

`basicTask`는 구현할 과제 종류예요. 기본값 'Tracked3DVR'은 머리 움직임 추적이 이끄는 입체 3D 렌더링이고, 'Stereoscopic'은 머리 추적 없는 입체 자극 표시, 'Monoscopic'은 장치를 일반 모니터처럼 쓰는 단안 자극 표시예요. 단안·입체 모드에서는 양쪽 눈에 같은 시야를 제시해 순수 2D 그리기가 눈별 투영 변환 없이 되게 하고, 'Tracked3DVR'에서는 착용자 코에 가려지는 영역을 피하며 볼 수 있는 영역을 최대화하도록 눈마다 다른 시야를 써요. 단안·입체 모드에서는 `PsychOpenXR('View2DParameters', ...)`로 2D 뷰의 겉보기 크기와 위치를 바꿀 수 있어요.

`basicRequirements`는 하나의 문자열로 합칠 수 있는 키워드들이에요. 'ForceSize=widthxheight'는 자극 이미지 버퍼 크기를 픽셀 단위로 강제하고(예: 'ForceSize=2200x1200') 하드웨어·드라이버 최대값으로 잘려요. 'Float16Display'는 16 bpc float 렌더링·컴포지팅·표시를 요청하고, 생략하면 감마 약 2.2의 8 bpc sRGB 형식이 기본이에요. 'ForbidMultiThreading'은 시각 제시의 멀티스레딩을 전면 금지해요. 독점 OpenXR 런타임 버그 회피나 성능용이지만, 제시 타이밍·타임스탬핑 신뢰성과 시각 품질이 크게 나빠질 수 있어요.

'Use2DViewsWhen3DStopped'는 `PsychVRHMD('Stop', hmd)`로 긴밀한 추적·애니메이션 루프를 멈췄다고 알릴 때 입체 2D 뷰로 전환하고, `PsychVRHMD('Start', hmd)` 뒤에 3D 뷰로 돌아가요. 가상 화면 거리는 기본 1미터이고 '2DViewDistMeters=2.1' 같은 키워드로 바꿀 수 있어요. 'DontCareAboutVisualGlitchesWhenStopped'는 멈춤 구간의 시각 결함을 감수해 멀티스레딩을 피하게 해요.

'NoTimingSupport'는 고정밀·고신뢰 제시 타이밍이 필요 없다고 알려 성능 최적화를 허용해요. 'TimingSupport'는 그 타이밍을 요청하는데, OpenXR 규격 v1.0.26(2023년 1월) 기준으로는 신뢰할 수 있는 제시 타임스탬핑 수단이 없고 테스트된 독점 런타임은 모두 타이밍 지원이 심각하게 깨져 있으며, Linux의 오픈소스 Monado 런타임만 신뢰할 수 있는 구현을 제공해요. Monado가 아닌 런타임에서는 멀티스레딩 우회책 때문에 제시 프레임률이 장치 최대 주사율(refresh rate)의 절반 이하로 떨어질 수 있어요. 키워드를 생략하면 드라이버가 추측하는데, `Screen('Flip', window)`처럼 자극 시작 시점을 지정하지 않으면 정밀 타이밍이 필요 없다고 가정하고, tWhen을 지정하면 그때부터 멀티스레딩 동작으로 전환해요.

'TimestampingSupport'와 'NoTimestampingSupport'는 제시 타임스탬프 품질을 명시해요. 신뢰할 수 있는 타임스탬핑이 꼭 필요하면 Linux, 최신 Monado, 수정된 Mesa, 충분한 성능의 AMD·Intel GPU, Monado 지원 HMD 조합의 "Monado metrics timestamping hack"이 Psychtoolbox 3.0.19.2 기준 유일한 해법이라고 해요. fifo 파일을 만들고 monado-service와 Octave/Matlab 양쪽에 XRT_METRICS_FILE 환경 변수로 같은 경로를 넘기는 방식이며, 프레임률이 HMD 주사율(refresh rate)의 절반이나 3분의 1까지 떨어질 수 있어요.

'Eyetracking'은 내장 눈 추적기로 시선 추적을 요청해요. 드라이버는 가장 유능한 시선 추적 API부터 시도하고 안 되면 덜 유능한 쪽으로 물러나므로, 얻을 수 있는 정보량이 구현마다 크게 다를 수 있어요. `PsychVRHMD('GetInfo')`의 info.eyeTrackingSupported가 +1이면 시선 벡터 하나 이상, +2면 양안 눈별 데이터, +1024면 HTC 독점 SRAnipal을 뜻해요. 요청했고 지원되면 `PsychVRHMD('PrepareRender', ..., reqmask, ...)`에 reqmask 플래그 +4를 줘서 최근 시선 샘플을 받을 수 있어요. Windows의 HTC HMD와 SRAnipal 조합에서는 양안 눈별 데이터와 합성된 세 번째 "사이클롭스 눈", 동공 크기(mm), 눈 뜸 정도까지 보고하고 HTC Vive Pro Eye에서 최대 120 Hz까지 가능했어요. 그 밖의 조합에서는 XR_EXT_eye_gaze_interaction 확장의 단일 시선 벡터·위치만 오고, 원점·시간·시간 해상도가 정해져 있지 않으며 Vive Pro Eye에서는 최대 60 Hz, 16.6 ms 해상도였어요.

'Handtracking'은 관절이 있는 손·손가락 추적을 요청해요. info.articulatedHandTrackingSupported가 +1이면 기본 손 추적이 지원되고 0이면 지원이 없어요. 요청했고 지원되면 PrepareRender에 reqmask 플래그 +8을 줘서 손 추적 샘플을 받을 수 있어요.

`basicQuality`는 품질과 연산량의 맞교환이에요. 0은 가장 낮은 품질과 가장 낮은 성능 요구, 1은 최대 품질과 최대 연산 부하이고, 0과 1 사이 값으로 조절해요.

[역주] 원문은 "first detected devide", "recommmended", "evaulate", "accomodation", "explicitely", "path the same path", "openess" 같은 오타가 있어요.
