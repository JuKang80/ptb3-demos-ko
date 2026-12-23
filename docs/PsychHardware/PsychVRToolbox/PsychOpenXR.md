# PsychOpenXR — OpenXR 지원 XR 하드웨어 상위 드라이버

- 원문: https://psychtoolbox.org/docs/PsychOpenXR
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (원문이 길어 AutoSetupHMD와 주요 키워드 중심, 하위 명령 전체 목록은 미확인)

OpenXR을 지원하는 XR 하드웨어용 상위 드라이버예요. 벤더가 다른 XR 장치까지 이식 가능한 코드는 PsychVRHMD를 쓰는 게 좋고, OpenXR 전용 기능은 섞어 쓸 수 있어요. 설정법은 OpenXR 문서를 보라고 해요.

## 주요 사용법

- `oldverbosity = PsychOpenXR('Verbosity' [, newverbosity]);` — 0=조용함, 1=오류만, 2=경고, 3=정보, 4=디버그예요.
- `hmd = PsychOpenXR('AutoSetupHMD' [, basicTask='Tracked3DVR'][, basicRequirements][, basicQuality=0][, deviceIndex]);` — OpenXR 장치를 열어 기본 렌더링·표시 파라미터로 설정하고 PsychImaging 설정 줄을 생성해요. 온스크린 창이 닫히면 연결도 자동 종료돼요. 연결된 장치가 없으면 빈 [] 핸들을 반환하고, 기계당 장치 하나만 지원돼요.
- `basicTask`는 'Tracked3DVR'(기본, 헤드 트래킹 입체 3D), 'Stereoscopic'(트래킹 없는 입체), 'Monoscopic'(일반 모니터 같은 단안)예요. 단안·입체 모드에서는 `[oldPosition, oldSize, oldOrientation] = PsychOpenXR('View2DParameters', hmd, eye [, position][, size][, orientation]);`로 2D 뷰의 겉보기 크기와 위치를 바꿀 수 있어요.
- `basicRequirements` 주요 키워드: 'ForceSize=widthxheight'(버퍼 크기 강제), 'Float16Display'(16 bpc float 요청, 생략 시 sRGB 약 감마 2.2 8 bpc), 'ForbidMultiThreading'(멀티스레딩 전면 금지; 독점 런타임 버그 회피나 성능용이지만 타이밍 신뢰성과 시각 품질이 나빠질 수 있음), 'Use2DViewsWhen3DStopped'(Stop 중 2D 뷰 사용, 가상 화면 거리 기본 1미터, '2DViewDistMeters=2.1' 등으로 변경), 'DontCareAboutVisualGlitchesWhenStopped', 'NoTimingSupport' / 'TimingSupport', 'TimestampingSupport' / 'NoTimestampingSupport'.

## 타이밍 주의

OpenXR 규격 v1.0.26(2023년 1월) 기준으로는 신뢰할 수 있는 제시 타임스탬핑 수단이 없고, 테스트된 독점 OpenXR 런타임은 모두 타이밍 지원이 심각하게 깨져 있다고 해요. Linux의 오픈소스 Monado 런타임만 신뢰할 수 있는 구현을 제공해요. Monado가 아닌 런타임에서 'TimingSupport'를 요청하면 멀티스레딩 우회책을 써서 제시 프레임률이 HMD 최대 주사율(refresh rate)의 절반 이하로 떨어질 수 있어요. 키워드를 생략하면 드라이버가 추측하는데, `Screen('Flip', window)`처럼 자극 시작 시점을 지정하지 않으면 정밀 타이밍이 필요 없다고 가정하고, tWhen을 지정하면 그때부터 멀티스레딩 동작으로 전환해요.

신뢰할 수 있는 타임스탬핑이 꼭 필요하면 Linux + 최신 Monado + 수정된 Mesa + 충분한 성능의 AMD·Intel GPU + Monado 지원 HMD 조합의 "Monado metrics timestamping hack"이 현재 유일한 해법이라고 해요(Psychtoolbox 3.0.19.2 기준).

[역주] 원문에 "devide", "recommmended", "evaulate" 오타가 있어요.
