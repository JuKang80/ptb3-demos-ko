# PsychOpenXR('SetupRenderingParameters') — 렌더링 파라미터 설정

- 원문: https://psychtoolbox.org/docs/PsychOpenXR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`PsychOpenXR('SetupRenderingParameters', hmd [, basicTask='Tracked3DVR'][, basicRequirements][, basicQuality=0][, fov=[HMDRecommended]][, pixelsPerDisplay=1])`

장치 `hmd`에 속성을 질의하고, 장치에 제대로 표시하기 위해 PsychImaging으로 온스크린 창을 열 준비로 내부 렌더링 파라미터를 설정해요. 선택 파라미터 `basicTask`, `basicRequirements`, `basicQuality`의 의미는 위 'AutoSetupHMD' 절을 보세요.

- `fov`는 시선 방향 기준 도 단위 선택 시야각으로 [leftdeg, rightdeg, updeg, downdeg]예요. `fov`를 생략하면 장치 런타임에 좋은 기본 시야각을 물어 그 값을 써요. 시야각은 현재 선택된 사용자의 장치 사용자 프로필 설정에 따라 달라질 수 있어요. 주의: 이 파라미터는 표준 OpenXR 1.0 백엔드의 3D 모드, 즉 basicTask '3DVR'나 'Tracked3DVR'에서는 현재 드라이버가 무시해요. 드라이버가 3D 원근 정확 렌더링용 최적 시야각을 자동 선택하기 때문이에요. 2D 모드 'Monoscopic'이나 'Stereoscopic', 또는 루프가 멈춘 3D 모드에서는 지정한 시야각을 사용 중인 2D 뷰의 위치·크기 계산에 써요. 생략하면 드라이버가 의미 있는 시야각을 자동 검출하려 해요. 불가능하면 Oculus Rift CV-1 HMD의 하드코딩 값을 폴백으로 써요. 이 모든 경우 'PerEyeFOV' 키워드는 기본 뷰 설정 방식을 바꿔요. 최소 수직 시야각 min(updeg, downdeg)만 고려하고 자극 이미지 종횡비를 유지하도록 가로 크기를 계산하는 방식에서, 모양 왜곡이 생기더라도 모든 시야각 파라미터를 고려하는 방식으로 바꿔요.
- `pixelsPerDisplay`는 왜곡 중심에서 렌더 대상 픽셀 수와 디스플레이 픽셀 수의 비율이에요. 생략하면 기본값 1.0이에요. 낮은 값은 품질을 낮추는 대신 성능을 높일 수 있어요.

[역주] 원문 호출 구문에는 기본값 표기가 `fov=[HMDRecommended]`로 적혀 있어 실제 기본값 표기는 미확인이에요.
