# PsychOculusVR('PanelOverdriveParameters') — 패널 오버드라이브 파라미터

- 원문: https://psychtoolbox.org/docs/PsychOculusVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`oldSettings = PsychOculusVR('PanelOverdriveParameters', hmd [, newparams]);`

패널 오버드라이브 모드의 이전 설정을 `oldSettings`로 반환하고, 선택 인자 `newparams`로 새 설정을 지정할 수 있어요. 'FastResponse' 모드가 켜져 있을 때 Rift DK-2의 OLED 패널 오버드라이브 동작 파라미터를 바꿔요. `newparams`는 `[upscale, downscale, gamma]` 벡터예요.

- `gamma = 1`이면 감마 2.2 보정 공간에서 오버드라이브 부스트를 수행하도록 감마/디감마 패스를 써요. 시작 시 기본값이에요.
- `upscale`은 상승하는 픽셀 색 강도 값을 얼마나 부스트할지예요. 기본값은 0.10으로 10% 부스트예요.
- `downscale`은 상승하는 픽셀 색 강도 값을 얼마나 줄일지예요. 기본값은 0.05로 5% 감소예요.

Rift DK-2 OLED 패널 컨트롤러는 강도가 떨어질 때보다 올라갈 때 더 느려서, 하강 방향보다 상승 방향의 부스트가 더 커요.

[역주] 원문은 `downscale` 설명도 "상승하는(rising) 픽셀 색 강도 값"으로 적고 있어요. 뒤 문맥상 하강(falling)의 오기일 수 있으나 원문만으로는 미확인이에요. 또 벡터 순서는 `[upscale, downscale, gamma]`인데 설명은 gamma부터 나와요.
