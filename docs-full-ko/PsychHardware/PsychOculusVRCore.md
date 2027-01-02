# PsychOculusVRCore — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychOculusVRCore
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychOculusVRCore — Oculus VR 하드웨어 저수준 MEX 드라이버](../../docs/PsychHardware/PsychOculusVRCore.md)

---

##### Psychtoolbox > PsychOculusVRCore

`PsychOculusVRCore` — Oculus VR 하드웨어용 Psychtoolbox 드라이버입니다.

이 드라이버를 사용하면 Oculus Rift DK1/DK2를 제어할 수 있으며, 향후에는 미래의 Oculus 장치들도 제어할 수 있기를 기대합니다.

`PsychOculusVRCore` 드라이버는 MIT 라이선스 조건에 따라 제공됩니다.
자세한 내용은 Psychtoolbox 루트 폴더에서 `help License.txt`를 참고합니다.

이 드라이버가 작동하려면 현재 Oculus VR 런타임 버전 0.5.0.1이 필요합니다.

### 사용법 (Usage)

일반 사용자 스크립트에서 사용하는 함수:

```matlab
oldVerbosity = PsychOculusVRCore('Verbosity' [, verbosity]);
numHMDs = PsychOculusVRCore('GetCount');
[oculusPtr, modelName] = PsychOculusVRCore('Open' [, deviceIndex=0]);
PsychOculusVRCore('Close' [, oculusPtr]);
showHSW = PsychOculusVRCore('GetHSWState', oculusPtr [, dismiss]);
oldPersistence = PsychOculusVRCore('SetLowPersistence', oculusPtr [, lowPersistence]);
oldDynamicPrediction = PsychOculusVRCore('SetDynamicPrediction', oculusPtr [, dynamicPrediction]);
PsychOculusVRCore('Start', oculusPtr);
PsychOculusVRCore('Stop', oculusPtr);
state = PsychOculusVRCore('GetTrackingState', oculusPtr [, predictionTime=0]);
[projL, projR] = PsychOculusVRCore('GetStaticRenderParameters', oculusPtr [, clipNear=0.01][, clipFar=10000.0]);
[eyePoseL, eyePoseR, tracked, frameTiming] = PsychOculusVRCore('StartRender', oculusPtr);
[eyePose, eyeIndex] = PsychOculusVRCore('GetEyePose', oculusPtr, renderPass);
```

보통 Psychtoolbox 내부에서만 사용하는 함수:

```matlab
[width, height, fovPort] = PsychOculusVRCore('GetFovTextureSize', oculusPtr, eye [, fov=[HMDRecommended]][, pixelsPerDisplay=1]);
[width, height, viewPx, viewPy, viewPw, viewPh, pptax, pptay, hmdShiftx, hmdShifty, hmdShiftz, meshVertices, meshIndices, uvScaleX, uvScaleY, uvOffsetX, uvOffsetY] = PsychOculusVRCore('GetUndistortionParameters', oculusPtr, eye [, inputWidth][, inputHeight][, fov]);
[eyeRotStartMatrix, eyeRotEndMatrix] = PsychOculusVRCore('GetEyeTimewarpMatrices', oculusPtr, eye [, waitForTimewarpPoint=0]);
PsychOculusVRCore('EndFrameTiming', oculusPtr);
result = PsychOculusVRCore('LatencyTester', oculusPtr, cmd);
```
