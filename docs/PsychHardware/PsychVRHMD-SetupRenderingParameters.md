# PsychVRHMD('SetupRenderingParameters') — HMD 렌더링 파라미터 설정

- 원문: https://psychtoolbox.org/docs/PsychVRHMD
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`PsychVRHMD('SetupRenderingParameters', hmd [, basicTask='Tracked3DVR'][, basicRequirements][, basicQuality=0][, fov=[HMDRecommended]][, pixelsPerDisplay=1])`

HMD `hmd`의 속성을 조회하고, PsychImaging으로 온스크린 창을 열어 HMD에 제대로 표시하기 위한 내부 렌더링 파라미터를 설정해요. 선택 인자 `basicTask`, `basicRequirements`, `basicQuality`의 의미는 AutoSetupHMD 설명을 참고해요.

`fov`는 시선 방향 기준 도 단위 시야각 `[leftdeg, rightdeg, updeg, downdeg]`예요. 생략하면 HMD 런타임에 좋은 기본 시야각을 물어 사용해요. 시야각은 현재 선택된 사용자의 HMD 사용자 프로필 설정에 좌우될 수 있어요. OpenXR 백엔드 드라이버에서는 항상 쓰이는 건 아니며, 자세한 건 PsychOpenXR('SetupRenderingParameters') 설명을 참고해요.

`pixelsPerDisplay`는 왜곡 중심에서 렌더 타깃 픽셀 수와 디스플레이 픽셀 수의 비율이에요. 생략하면 기본값 1.0이고, 낮추면 품질이 떨어지는 대신 성능이 좋아질 수 있어요.
