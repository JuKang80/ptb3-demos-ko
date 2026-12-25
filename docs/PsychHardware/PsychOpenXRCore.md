# PsychOpenXRCore — OpenXR 호환 XR 하드웨어 드라이버 메인·하위 명령 목록

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (소개와 하위 명령 목록 전부, 라이선스 세부 문구는 요약)

PsychOpenXRCore는 OpenXR 호환 VR/AR/MR/XR 하드웨어용 Psychtoolbox 드라이버예요. 버전 1.x의 적합한 OpenXR 런타임이 지원하는 XR 장치를 사용할 수 있게 해요.

저작권은 2022-2026 Mario Kleiner에게 있고 MIT 라이선스로 배포돼요. 실험적인 Monado 전용 타임스탬핑 구현을 위해 nanopb 프로토콜 버퍼 파싱 라이브러리(zlib 라이선스)와 FOSS Monado OpenXR 런타임 파일 일부(Boost Software License BSL-1.0)가 정적으로 포함돼 있어요.

## 일반 사용자 스크립트가 쓰는 함수 (대부분 PsychVRHMD()나 PsychOpenXR()를 거쳐 간접 사용)

- `oldVerbosity = PsychOpenXRCore('Verbosity' [, verbosity]);`
- `numDevices = PsychOpenXRCore('GetCount');`
- `[openxrPtr, modelName, runtimeName, hasEyeTracking, hasHandTracking] = PsychOpenXRCore('Open' [, deviceIndex=0]);`
- `PsychOpenXRCore('Close' [, openxrPtr]);`
- `controllerTypes = PsychOpenXRCore('Controllers', openxrPtr);`
- `[oldType, spaceSize] = PsychOpenXRCore('ReferenceSpaceType', openxrPtr [, newType]);`
- `oldType = PsychOpenXRCore('ViewType', openxrPtr [, viewLayerType]);`
- `[oldPosition, oldSize, oldOrientation] = PsychOpenXRCore('View2DParameters', openxrPtr, eye [, position][, size][, orientation]);`
- `oldNeed = PsychOpenXRCore('NeedLocateForProjectionLayers', openxrPtr [, needLocate]);`
- `oldEnable = PsychOpenXRCore('PresenterThreadEnable', openxrPtr [, enableThread]);`
- `PsychOpenXRCore('Start', openxrPtr);`
- `PsychOpenXRCore('Stop', openxrPtr);`
- `[state, touch, gaze, hands] = PsychOpenXRCore('GetTrackingState', openxrPtr [, predictionTime=nextFrame][, reqMask=all]);`
- `input = PsychOpenXRCore('GetInputState', openxrPtr, controllerType);`
- `pulseEndTime = PsychOpenXRCore('HapticPulse', openxrPtr, controllerType [, duration=2.5][, freq][, amplitude=1.0]);`
- `[projL, projR, fovL, fovR] = PsychOpenXRCore('GetStaticRenderParameters', openxrPtr [, clipNear=0.01][, clipFar=10000.0]);`

## 보통 Psychtoolbox 내부에서만 쓰는 함수

- `[width, height, recMSAASamples, maxMSAASamples, maxWidth, maxHeight] = PsychOpenXRCore('GetFovTextureSize', openxrPtr, eye);`
- `videoRefreshDuration = PsychOpenXRCore('CreateAndStartSession', openxrPtr, deviceContext, openGLContext, openGLDrawable, openGLConfig, openGLVisualId, use3DMode, multiThreaded [, srcTexIds]);`
- `[width, height, numTextures, imageFormat] = PsychOpenXRCore('CreateRenderTextureChain', openxrPtr, eye, width, height, floatFormat, numMSAASamples);`
- `texObjectHandle = PsychOpenXRCore('GetNextTextureHandle', openxrPtr, eye);`
- `[tPredictedOnset, tPredictedFutureOnset] = PsychOpenXRCore('PresentFrame', openxrPtr [, when=0]);`
- `timingSupport = PsychOpenXRCore('TimingSupport' [, openxrPtr]);`
