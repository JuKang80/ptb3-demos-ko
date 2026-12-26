# PsychOpenHMDVRCore — OpenHMD 지원 VR 하드웨어 드라이버

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVRCore
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (사용법 목록 전부)

OpenHMD가 지원하는 VR 하드웨어용 Psychtoolbox 드라이버예요. Rift DK1/DK2/CV1, HTC Vive, PSVR 같은 OpenHMD 지원 하드웨어를 제어할 수 있어요.

드라이버는 MIT 라이선스 조건으로 제공되고, 자세한 내용은 Psychtoolbox 루트 폴더의 `help License.txt`를 보라고 안내해요. 동작하려면 OpenHMD 라이브러리 버전 0.3 이상이 필요하고, 그 라이브러리는 Boost 1.0 라이선스로 배포돼요(http://www.openhmd.net).

사용법 목록이에요.

- `oldVerbosity = PsychOpenHMDVRCore('Verbosity' [, verbosity]);`
- `numHMDs = PsychOpenHMDVRCore('GetCount');`
- `[openhmdPtr, modelName, panelSizeX, panelSizeY, controllerTypes, controllerFlags] = PsychOpenHMDVRCore('Open' [, deviceIndex=0]);`
- `PsychOpenHMDVRCore('Close' [, openhmdPtr]);`
- `oldPersistence = PsychOpenHMDVRCore('SetLowPersistence', openhmdPtr [, lowPersistence]);`
- `PsychOpenHMDVRCore('Start', openhmdPtr);`
- `PsychOpenHMDVRCore('Stop', openhmdPtr);`
- `input = PsychOpenHMDVRCore('GetInputState', openhmdPtr, controllerType);`
- `[state, touch] = PsychOpenHMDVRCore('GetTrackingState', openhmdPtr [, predictionTime=0]);`
- `pulseEndTime = PsychOpenHMDVRCore('HapticPulse', openhmdPtr, controllerType [, duration=2.5][, freq=1.0][, amplitude=1.0]);`
- `[projL, projR, ipd] = PsychOpenHMDVRCore('GetStaticRenderParameters', openhmdPtr [, clipNear=0.01][, clipFar=10000.0]);`
- `[eyePose, eyeIndex, glModelviewMatrix] = PsychOpenHMDVRCore('GetEyePose', openhmdPtr, renderPass);`
- `[width, height, fovPort] = PsychOpenHMDVRCore('GetFovTextureSize', openhmdPtr, eye, metersPerTanAngleAtCenter [, fov=[HMDRecommended]]);`
- `[width, height, hmdShiftx, hmdShifty, hmdShiftz, abberation, distortion, scrnHorSize, scrnVertSize] = PsychOpenHMDVRCore('GetUndistortionParameters', openhmdPtr, eye [, inputWidth][, inputHeight][, fov]);`
- `[vertexShaderSrc, fragmentShaderSrc] = PsychOpenHMDVRCore('GetCorrectionShaders', openhmdPtr);`

[역주] 원문은 `abberation`으로 표기해요. 올바른 철자는 aberration(수차)이에요. 변수명이라 원문 그대로 뒀어요.
