# PsychOculusVR1('AutoSetupHMD') — HMD 자동 설정

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`hmd = PsychOculusVR1('AutoSetupHMD' [, basicTask='Tracked3DVR'][, basicRequirements][, basicQuality=0][, deviceIndex]);`

Oculus HMD를 열고 좋은 기본 렌더링·표시 파라미터로 설정한 뒤, HMD에 제대로 표시되도록 Psychtoolbox 이미징 파이프라인을 설정하는 `PsychImaging('AddTask', …)` 줄을 생성해요. HMD에 표시하는 온스크린 창이 닫히면 장치 연결도 자동 종료돼요. 성공하면 HMD 핸들 `hmd`를 반환해요.

기본적으로 처음 감지된 HMD를 쓰고, 연결된 VR HMD가 없으면 빈 `[]` 핸들을 반환해요. 선택 인자 `deviceIndex`로 특정 HMD를 고를 수 있지만 기계당 HMD 하나만 지원돼서, 원문은 이 인자가 아마 앞으로나 쓸모 있을 거라고 해요.

`basicTask` 기본값 'Tracked3DVR'은 머리 움직임 트래킹으로 구동되는 입체 3D 렌더링이에요. 'Stereoscopic'은 헤드 트래킹 없는 입체 자극 표시, 'Monoscopic'은 HMD를 특수한 표준 모니터처럼 쓰는 단안 자극 표시예요. 'Monoscopic'과 'Stereoscopic'에서는 양쪽 눈에 동일한 시야각을 제시해 순수 2D 그리기가 눈별 투영 변환 없이 동작하고, 'Tracked3DVR'에서는 코에 가려지는 아티팩트를 피하면서 볼 수 있는 영역을 최대화하도록 눈마다 다른 시야각을 써요.

`basicRequirements`는 한 문자열로 합칠 수 있는 키워드예요. 'DebugDisplay'는 HMD에 표시되는 출력을 온스크린 창에도 보여주는데 성능·지연·타이밍에 나쁜 영향을 줘 디버깅용으로만 써야 해요. 기본적으로 이런 디버그 출력은 없고 온스크린 창은 데스크톱에 실제로 표시되지 않아요. 'Float16Display'는 16 bpc float 형식의 렌더링·합성·표시를 요청해요. 자극을 16 bpc 선형 부동소수점 형식으로 렌더링·후처리하고 VR 컴포지터에 보낼 최종 렌더 버퍼로 16 bpc half-float 텍스처를 할당해요. 컴포지터가 높은 원본 정밀도를 활용할지는 컴포지터와 HMD에 달렸어요. 생략하면 sRGB 형식, 즉 대략 감마 2.2인 8 bpc 형식을 요청하는데 이는 최소 Oculus Rift CV1 디스플레이의 감마 응답 곡선에 최적화된 값이에요.

'ForceSize=widthxheight'는 런타임 권장값을 덮어써 자극 이미지 버퍼 크기를 픽셀 단위로 고정해요. 예를 들어 'ForceSize=2200x1200'은 너비 2200픽셀, 높이 1200픽셀 버퍼예요. 기본적으로 드라이버가 장치에 좋은 품질을 주는 값을 고르고, 지정값은 하드웨어와 드라이버 조합이 지원하는 최대값으로 제한돼요. 'PerEyeFOV'는 'Monoscopic'이나 'Stereoscopic'에서도 눈별 개별·비대칭 시야각 사용을 요청해요. 시야가 넓어지지만 사용자 코드가 눈마다 적절한 3D 투영 행렬을 고르는 등 서로 다른 비대칭 시야각에 맞춰야 해요.

'TimingSupport'는 고정밀·고신뢰 타이밍을 뜻하지만, 원문은 이 드라이버의 제시 타이밍은 신뢰할 수 없고 불안정하며 부정확하다고 봐야 해서 쓸모없다고 명시해요.

`basicQuality`는 품질과 필요한 연산 능력의 절충이에요. 0은 최저 품질·최저 성능 요구, 1은 최대 품질·최대 연산 부하이고, 0과 1 사이 값으로 절충을 바꿔요.

[역주] 원문에 "recommmended", "unprecise" 표기가 있어요. 또 'ForceSize' 설명에서 pixelsPerDisplay 위치를 PsychOpenXR('SetupRenderingParameters')로 적은 부분은 복사 오류로 보여요.
