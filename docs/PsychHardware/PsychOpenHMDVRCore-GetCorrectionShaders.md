# PsychOpenHMDVRCore('GetCorrectionShaders') — VR 워프 패스 셰이더 소스 조회

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVRCore-GetCorrectionShaders
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부, fragmentShaderSrc 설명은 원문에 없어 미확인)

`[vertexShaderSrc, fragmentShaderSrc] = PsychOpenHMDVRCore('GetCorrectionShaders', openhmdPtr);`

OpenHMD 장치 `openhmdPtr`의 VR 워프(warp) 패스용 GLSL 셰이더 소스 코드를 반환해요.

- `vertexShaderSrc` — 사용할 버텍스 셰이더의 소스 코드예요.
- `fragmentShaderSrc` — 원문에 설명이 없어 미확인이에요.
