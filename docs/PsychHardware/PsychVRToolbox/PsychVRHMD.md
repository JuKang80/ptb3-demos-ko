# PsychVRHMD — VR HMD 범용 상위 드라이버

- 원문: https://psychtoolbox.org/docs/PsychVRHMD
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (원문이 길어 AutoSetupHMD와 주요 키워드 중심, 하위 명령 전체 목록은 미확인)

서로 다른 VR 헤드마운트 디스플레이의 공통 상위 기능을 하나의 함수로 묶은 드라이버예요. 범용 호출을 필요에 따라 장치별 드라이버로 넘겨줘요.

## AutoSetupHMD

`hmd = PsychVRHMD('AutoSetupHMD' [, basicTask][, basicRequirements][, basicQuality][, vendor][, deviceIndex]);`

연결된 첫 HMD를 자동으로 감지해 합리적인 기본 파라미터로 설정하고 장치 핸들 `hmd`를 반환해요. 시스템이 에뮬레이션된 것까지 포함해 어떤 HMD도 지원하지 않으면 아무것도 하지 않고 빈 핸들(hmd = [])을 반환해요.

`basicTask` 기본값은 'Tracked3DVR'로, 헤드 모션 트래킹이 이끄는 입체 3D 렌더링이에요. '3DVR'은 트래킹 없는 입체 3D, 'Stereoscopic'은 헤드 트래킹 없는 입체 자극 표시, 'Monoscopic'은 HMD를 일반 디스플레이 모니터처럼 쓰는 단안 표시예요. 단안·입체 모드에서는 `PsychVRHMD('View2DParameters', hmd, eye [, position][, size][, orientation]);`로 2D 뷰의 겉보기 크기와 위치를 바꿀 수 있는데, 이 명령은 OpenXR 드라이버에서 완전히 지원되고 구 Oculus·Oculus-1·OpenHMD 드라이버에서는 아무것도 하지 않고 NaN만 반환해요.

## basicRequirements 주요 키워드

여러 문자열을 하나의 `basicRequirements` 문자열로 결합할 수 있어요.

- 'DebugDisplay': HMD에 표시되는 출력을 Psychtoolbox 온스크린 창에도 보여줘요. 성능·지연·타이밍에 나쁜 영향을 주므로 디버깅용으로만 써야 해요. 기본값은 디버그 출력 없음이고, 구 클래식 Oculus 드라이버에서는 조용히 무시돼요.
- 'Float16Display': 일부 HMD·드라이버에서 16 bpc float 형식으로 렌더링·합성·표시를 요청해요. 생략하면 일부 드라이버에서는 sRGB(대략 감마 2.2, 8 bpc) 형식이 기본이에요.
- 'ForceSize=widthxheight': 자극 이미지 버퍼 크기를 픽셀로 강제해요(예: 'ForceSize=2200x1200'). 하드웨어+드라이버 조합이 지원하는 최대값으로 제한돼요.
- 'ForbidMultiThreading': 시각 제시에 멀티스레딩을 어떤 목적으로도 금지해요. 독점 OpenXR 런타임의 심각한 버그를 피하거나 성능을 끝까지 짜낼 때 쓰지만, 많은 런타임에서 신뢰할 수 있는 제시 타이밍·타임스탬핑이 불가능해지고 시각적 결함이 생길 수 있어요.
- 'Use2DViewsWhen3DStopped': '3DVR'/'Tracked3DVR' 작업 중 스크립트가 `PsychVRHMD('Stop', hmd)`를 호출해 빡빡한 트래킹·애니메이션 루프를 돌리지 않을 때, 순수 2D 표시와 같은 2D 뷰·기하를 쓰게 해요. 시행 사이 지시문·피드백·고정 십자 표시처럼 트래킹 없는 내용을 보여줄 때 유용해요. 가상 화면 거리 기본값은 1미터이고 '2DViewDistMeters=2.1' 같은 키워드로 바꿀 수 있어요.
- 'DontCareAboutVisualGlitchesWhenStopped': 스크립트가 연속 애니메이션을 돌리지 않을 때 생길 수 있는 시각적 결함을 신경 쓰지 않겠다고 알려 멀티스레딩을 피해요.
- 'TimingPrecisionIsCritical': 시각 제시 타이밍과 타임스탬핑을 다른 무엇보다 우선하라는 신호예요.
- 'NoTimingSupport' / 'TimingSupport': 고정밀·고신뢰 타이밍이 필요 없는지, 필요한지를 지정해요. 원문 기준으로 현재 견고하고 신뢰할 수 있는 타이밍이 가능한 것은 주로 특수 Linux VR/AR/MR/XR 드라이버예요. 구 PsychOculusVR과 PsychOpenHMDVR은 Linux/X11 별도 X-Screen에서 완벽한 타이밍을 내고, PsychOculusVR1(Windows)은 본질적으로 신뢰할 수 없으며, PsychOpenXR은 런타임에 크게 좌우돼요. OpenXR 규격 v1.0.26(2023년 1월) 기준으로는 신뢰할 수 있는 타임스탬핑 수단이 없고, Linux의 오픈소스 Monado 런타임만 신뢰할 수 있는 구현을 제공한다고 해요. 키워드를 생략하면 드라이버가 필요 여부를 추측해요. `Screen('Flip', window)`처럼 자극 시작 시점을 지정하지 않으면 정밀 타이밍이 필요 없다고 가정하고, tWhen을 지정하면 그때부터 멀티스레딩 동작으로 전환해 성능이 크게 떨어질 수 있어요.
- 'TimestampingSupport' / 'NoTimestampingSupport': `Screen('Flip')` 반환 타임스탬프의 품질이 필요한지 지정해요. 둘 다 생략하면 드라이버가 추측해요.
- 'TimeWarp': 스캔아웃 시점의 눈 자세 예측으로 눈별 2D 이미지 타임워핑을 켜요. 주로 헤드 트래킹 3D 렌더링에서 의미가 있어요.
- 'LowPersistence': 망막에 닿는 시각 이미지 노출 시간을 짧게 유지하려 해요(펄스형 디스플레이 근사).

[역주] 원문에 "recommmended", "evaulate", "explicitely", "accomodation" 오타가 있어요.
