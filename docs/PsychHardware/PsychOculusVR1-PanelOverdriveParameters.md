# PsychOculusVR1('PanelOverdriveParameters') — 패널 오버드라이브 파라미터

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`oldSettings = PsychOculusVR1('PanelOverdriveParameters', hmd [, newparams]);`

사용 중단(deprecated)됐어요. 이 함수는 아무 동작도 하지 않아요. 옛 Oculus 드라이버와 `PsychVRHMD`와의 (하위) 호환성을 위해서만 존재해요.

패널 오버드라이브 모드의 이전 설정을 `oldSettings`로 반환하고, 선택적으로 `newparams`에 새 설정을 지정해요. `FastResponse` 모드가 활성일 때 Rift DK-2 OLED 패널 오버드라이브의 동작 파라미터를 바꿔요. `newparams`는 벡터 `[upscale, downscale, gamma]`예요.

- `gamma = 1`이면 감마/디감마 패스로 감마 2.2 보정 공간에서 오버드라이브 부스트를 수행해요. 시작 기본값이에요.
- `upscale`은 상승하는 픽셀 색 강도 값을 얼마나 부스트할지예요. 기본값은 0.10으로 10% 부스트예요.
- `downscale`은 상승하는 픽셀 색 강도 값을 얼마나 줄일지예요. 기본값은 0.05로 5% 감소예요.

[역주] 원문 `downscale` 설명이 `upscale`과 똑같이 "rising pixel color intensity values"(상승하는 값)라고 적혀 있어요. 뒤 문장에서 DK-2 OLED 패널 컨트롤러가 하강 강도보다 상승 강도에서 느려 상승 방향 부스트가 더 크다고 설명하므로, `downscale`은 하강하는 값(falling)의 오기로 보여요.

Rift DK-2 OLED 패널 컨트롤러는 하강 강도보다 상승 강도에서 느려요. 그래서 하강 방향보다 상승 방향의 부스트가 더 커요.
