# CV1Test — 포토미터를 이용한 HMD 타이밍 테스트

- 원문: https://psychtoolbox.org/docs/CV1Test
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

`res = CV1Test([waitframes=90][, useRTbox=0])` 형태로 써요. 포토미터를 이용해 HMD의 타이밍을 테스트하는 스크립트예요.

RTBox와 포토다이오드 같은 장비(예: ColorCal-II)가 필요하고, 이를 RTBox나 CRS Bits#의 TTL 트리거 입력에 연결해요.

원문 평가로는 PsychOculusVR1을 통한 OculusVR-1의 측정 타임스탬프·타이밍은 매우 나쁘고, Windows의 독점 OpenXR 런타임(OculusVR, SteamVR)과 Linux(SteamVR), 표준 Monado에서도 나쁘다고 해요. 반면 타임스탬핑을 지원하는 Linux + Mesa Vulkan 드라이버와 "metrics enhanced" Monado 조합에서는 거의 완벽한 타임스탬프를 얻었다고 하며, Oculus Rift CV-1과 HTC Vive Pro Eye를 AMD Raven Ridge APU(radv + 타이밍 확장, Monado metrics 모드)에서 테스트했을 때 ColorCal2와 시뮬레이션 HMD 모드의 Videoswitcher로 측정한 오차가 1밀리초 미만이었다고 해요.

같이 보기: PsychVRToolbox, OculusVR, PsychOculusVR1, ColorCal2.
