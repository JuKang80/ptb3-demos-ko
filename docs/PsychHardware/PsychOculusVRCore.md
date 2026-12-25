# PsychOculusVRCore — Oculus VR 하드웨어 드라이버

- 원문: https://psychtoolbox.org/docs/PsychOculusVRCore
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (사용법 목록 전부)

Oculus VR 하드웨어용 Psychtoolbox 드라이버예요. Oculus Rift DK1/DK2와, 앞으로는 장차 나올 Oculus 장치도 제어할 수 있기를 바란다고 원문에 적혀 있어요.

드라이버는 MIT 라이선스 조건으로 제공되고, 자세한 내용은 Psychtoolbox 루트 폴더의 `help License.txt`를 보라고 안내해요. 현재 동작하려면 Oculus VR 런타임 버전 0.5.0.1이 필요해요.

### 사용법

일반 사용자 스크립트에서 쓰는 함수예요.

- `oldVerbosity = PsychOculusVRCore('Verbosity' [, verbosity]);`
- `numHMDs = PsychOculusVRCore('GetCount');`
- `[oculusPtr, modelName] = PsychOculusVRCore('Open' [, deviceIndex=0]);`
- `PsychOculusVRCore('Close' [, oculusPtr]);`
- `showHSW = PsychOculusVRCore('GetHSWState', oculusPtr [, dismiss]);`
- `oldPersistence = PsychOculusVRCore('SetLowPersistence', oculusPtr [, lowPersistence]);`
- `oldDynamicPrediction = PsychOculusVRCore('SetDynamicPrediction', oculusPtr [, dynamicPrediction]);`
- `PsychOculusVRCore('Start', oculusPtr);`
- `PsychOculusVRCore('Stop', oculusPtr);`
- `state = PsychOculusVRCore('GetTrackingState', oculusPtr [, predictionTime=0]);`
- `[projL, projR] = PsychOculusVRCore('GetStaticRenderParameters', oculusPtr [, clipNear=0.01][, clipFar=10000.0]);`
- `[eyePoseL, eyePoseR, tracked, frameTiming] = PsychOculusVRCore('StartRender', oculusPtr);`
- `[eyePose, eyeIndex] = PsychOculusVRCore('GetEyePose', oculusPtr, renderPass);`

보통 Psychtoolbox 내부에서만 쓰는 함수예요.

- `[width, height, fovPort] = PsychOculusVRCore('GetFovTextureSize', oculusPtr, eye [, fov=[HMDRecommended]][, pixelsPerDisplay=1]);`
- `[width, height, viewPx, viewPy, viewPw, viewPh, pptax, pptay, hmdShiftx, hmdShifty, hmdShiftz, meshVertices, meshIndices, uvScaleX, uvScaleY, uvOffsetX, uvOffsetY] = PsychOculusVRCore('GetUndistortionParameters', oculusPtr, eye [, inputWidth][, inputHeight][, fov]);`
- `[eyeRotStartMatrix, eyeRotEndMatrix] = PsychOculusVRCore('GetEyeTimewarpMatrices', oculusPtr, eye [, waitForTimewarpPoint=0]);`
- `PsychOculusVRCore('EndFrameTiming', oculusPtr);`
- `result = PsychOculusVRCore('LatencyTester', oculusPtr, cmd);`
