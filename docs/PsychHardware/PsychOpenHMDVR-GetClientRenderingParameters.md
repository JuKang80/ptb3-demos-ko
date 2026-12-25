# PsychOpenHMDVR('GetClientRenderingParameters') — 클라이언트 렌더링 파라미터 조회

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`[bufferSize, imagingFlags, stereoMode] = PsychOpenHMDVR('GetClientRenderingParameters', hmd);`

HMD에 렌더링할 때 각 눈의 클라이언트 렌더 버퍼에 권장되는 픽셀 크기 `bufferSize` = `[width, height]`를 가져와요. `PsychOpenHMDVR('SetupRenderingParameters', hmd)`가 앞서 계산한 파라미터를 반환해요.

Screen 이미징 파이프라인 설정에 필요한 이미징 모드 플래그 `imagingFlags`와, 파이프라인에 필요한 `stereoMode`도 함께 반환해요.
