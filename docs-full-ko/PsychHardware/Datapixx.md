# Datapixx — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx — VPixx DataPixx 저수준 제어 MEX](../../docs/PsychHardware/Datapixx.md)

---

##### Psychtoolbox > Datapixx

### 사용법 (Usage)

```matlab
% 설정 함수 (Setup functions):
isReady = Datapixx('Open');
selectedDevice = Datapixx('SelectDevice' [, deviceType=-1] [, deviceName]);
isReady = Datapixx('IsReady');
isDatapixx = Datapixx('IsDatapixx');
isDatapixx2 = Datapixx('IsDatapixx2');
isViewpixx = Datapixx('IsViewpixx');
isViewpixx3D = Datapixx('IsViewpixx3D');
isPropixxCtrl = Datapixx('IsPropixxCtrl');
isPropixx = Datapixx('IsPropixx');
Datapixx('Close');

% 전역 시스템 정보 (Global system information):
ramSize = Datapixx('GetRamSize');
firmwareRev = Datapixx('GetFirmwareRev');
time = Datapixx('GetTime');
Datapixx('SetMarker');
marker = Datapixx('GetMarker');
supplyVoltage = Datapixx('GetSupplyVoltage');
supplyCurrent = Datapixx('GetSupplyCurrent');
is5VFault = Datapixx('Is5VFault');
tempCelcius = Datapixx('GetTempCelcius');
tempFarenheit = Datapixx('GetTempFarenheit');

% DAC (Digital to Analog Converter) 서브시스템:
dacNumChannels = Datapixx('GetDacNumChannels');
dacRanges = Datapixx('GetDacRanges');
Datapixx('SetDacVoltages', channelVoltagePairs);
dacVoltages = Datapixx('GetDacVoltages');
[nextBufferAddress, underflow, overflow] = Datapixx('WriteDacBuffer', bufferData [, bufferAddress=0] [, channelList=[0:numChannels-1]]);
Datapixx('SetDacSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, channelList=0] [, bufferBaseAddress=0] [, numBufferFrames=maxScheduleFrames]);
Datapixx('StartDacSchedule');
Datapixx('StopDacSchedule');
status = Datapixx('GetDacStatus');

% ADC (Analog to Digital Converter) 서브시스템:
adcNumChannels = Datapixx('GetAdcNumChannels');
adcRanges = Datapixx('GetAdcRanges');
adcVoltages = Datapixx('GetAdcVoltages');
Datapixx('EnableDacAdcLoopback');
Datapixx('DisableDacAdcLoopback');
Datapixx('EnableAdcFreeRunning');
Datapixx('DisableAdcFreeRunning');
Datapixx('SetAdcSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, channelList=0] [, bufferBaseAddress=4e6] [, numBufferFrames=maxScheduleFrames]);
Datapixx('StartAdcSchedule');
Datapixx('StopAdcSchedule');
[bufferData, bufferTimetags, underflow, overflow] = Datapixx('ReadAdcBuffer', numFrames [, bufferAddress]);
status = Datapixx('GetAdcStatus');

% DOUT (Digital Output) 서브시스템:
doutNumBits = Datapixx('GetDoutNumBits');
Datapixx('SetDoutValues', bitValues [, bitMask = hex2dec('00FFFFFF')])
doutValues = Datapixx('GetDoutValues');
Datapixx('EnableDoutButtonSchedules' [, mode = 0]);
Datapixx('DisableDoutButtonSchedules');
Datapixx('EnableDoutBacklightPulse');
Datapixx('DisableDoutBacklightPulse');
[nextBufferAddress, underflow, overflow] = Datapixx('WriteDoutBuffer', bufferData [, bufferAddress=8e6]);
Datapixx('SetDoutSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, bufferBaseAddress=8e6] [, numBufferFrames=maxScheduleFrames]);
Datapixx('StartDoutSchedule');
Datapixx('StopDoutSchedule');
Datapixx('EnablePixelMode');
Datapixx('DisablePixelMode');
Datapixx('EnableVsyncMode');
Datapixx('DisableVsyncMode');
status = Datapixx('GetDoutStatus');

% DIN (Digital Input) 서브시스템:
dinNumBits = Datapixx('GetDinNumBits');
dinValues = Datapixx('GetDinValues');
Datapixx('SetDinDataDirection', directionMask);
Datapixx('SetDinDataOut', dataOut);
doutValues = Datapixx('GetDinDataOut');
Datapixx('SetDinDataOutStrength', strength);
Datapixx('EnableDinDebounce');
Datapixx('DisableDinDebounce');
Datapixx('EnableDoutDinLoopback');
Datapixx('DisableDoutDinLoopback');
Datapixx('SetDinLog' [, bufferBaseAddress=12e6] [, numBufferFrames=1000]);
Datapixx('StartDinLog');
Datapixx('StopDinLog');
[logData, logTimetags, underflow] = Datapixx('ReadDinLog' [, numFrames]);
status = Datapixx('GetDinStatus');

% TOUCHPixx (터치 패널) 서브시스템:
Datapixx('EnableTouchpixx' [, touchPanelMode=0]);
Datapixx('DisableTouchpixx');
coordinates = Datapixx('GetTouchpixxCoordinates');
Datapixx('SetTouchpixxStabilizeDuration', duration);
Datapixx('SetTouchpixxLog' [, bufferBaseAddress=12e6] [, numBufferFrames=1000]);
Datapixx('StartTouchpixxLog');
Datapixx('StopTouchpixxLog');
[logCoords, logTimetags, underflow] = Datapixx('ReadTouchpixxLog' [, numFrames]);
Datapixx('EnableTouchpixxLogContinuousMode');
Datapixx('DisableTouchpixxLogContinuousMode');
status = Datapixx('GetTouchpixxStatus');

% 오디오 출력 (Audio Output) 서브시스템:
Datapixx('InitAudio');
Datapixx('SetAudioVolume', volume [, source=0]);
[nextBufferAddress, underflow, overflow] = Datapixx('WriteAudioBuffer', bufferData [, bufferAddress=16e6]);
delay = Datapixx('GetAudioGroupDelay', sampleRate);
Datapixx('SetAudioSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, lrMode=mono] [, bufferBaseAddress=16e6] [, numBufferFrames=maxScheduleFrames]);
Datapixx('StartAudioSchedule');
Datapixx('StopAudioSchedule');
status = Datapixx('GetAudioStatus');

% 마이크 입력 (Microphone input) 서브시스템:
Datapixx('SetMicrophoneSource', source [, gain]);
Datapixx('EnableAudioLoopback');
Datapixx('DisableAudioLoopback');
delay = Datapixx('GetMicrophoneGroupDelay', sampleRate);
Datapixx('SetMicrophoneSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, lrMode=mono] [, bufferBaseAddress=20e6] [, numBufferFrames=maxScheduleFrames]);
Datapixx('StartMicrophoneSchedule');
Datapixx('StopMicrophoneSchedule');
[bufferData, underflow, overflow] = Datapixx('ReadMicrophoneBuffer', numFrames [, bufferAddress]);
status = Datapixx('GetMicrophoneStatus');

% 비디오 (Video) 서브시스템:
Datapixx('SetVideoMode' [, mode=0]);
Datapixx('SetVideoGreyscaleMode' [, mode=1]);
Datapixx('SetVideoClut', clut);
Datapixx('SetVideoClutTransparencyColor', color);
Datapixx('EnableVideoClutTransparencyColorMode');
Datapixx('DisableVideoClutTransparencyColorMode');
Datapixx('SetVideoHorizontalSplit', mode(0=MIRROR,1=SPLIT,2=AUTO));
Datapixx('SetVideoVerticalStereo', mode(0=NO_STEREO,1=STEREO,2=AUTO));
Datapixx('SetVideoStereoEye', eye(1=Left,0=Right));
Datapixx('EnableVideoStereoBlueline');
Datapixx('DisableVideoStereoBlueline');
Datapixx('SetVideoStereoVesaWaveform', waveform);
Datapixx('EnableVideoHorizontalOverlay');
Datapixx('DisableVideoHorizontalOverlay');
Datapixx('SetVideoHorizontalOverlayBounds', boundsRect);
Datapixx('SetVideoHorizontalOverlayAlpha', alphaTable);
Datapixx('SetVideoPixelSyncLine', rasterLine [, singleLine=1] [, blankLine=1]);
Datapixx('EnableVideoScanningBacklight');
Datapixx('DisableVideoScanningBacklight');
Datapixx('EnableVideoRescanWarning');
Datapixx('DisableVideoRescanWarning');
Datapixx('SetVideoBacklightIntensity', intensity);
Datapixx('EnableVideoLcd3D60Hz');
Datapixx('DisableVideoLcd3D60Hz');
pixels = Datapixx('GetVideoLine' [, nPixels=HORIZONTAL_RESOLUTION]);
status = Datapixx('GetVideoStatus');

% PROPixx 전용 루틴 (PROPixx-specific routines):
Datapixx('SetPropixxDlpSequenceProgram' [, program=0]);
Datapixx('EnablePropixxCeilingMount');
Datapixx('DisablePropixxCeilingMount');
Datapixx('EnablePropixxRearProjection');
Datapixx('DisablePropixxRearProjection');
Datapixx('SetPropixx3DCrosstalk', crosstalk);
Datapixx('SetPropixx3DCrosstalkLR', crosstalk);
Datapixx('SetPropixx3DCrosstalkRL', crosstalk);
Datapixx('EnablePropixxLampLed');
Datapixx('DisablePropixxLampLed');
Datapixx('SetPropixxAwake');
Datapixx('SetPropixxSleep');
isAwake = Datapixx('IsPropixxAwake');
Datapixx('SetPropixxLedMask' [, mask=0]);
Datapixx('EnablePropixxQuad4x3d');
Datapixx('DisablePropixxQuad4x3d');
Datapixx('SetGrayLEDCurrents' [, index=0]);

% PROPixx T-Scope 모드 루틴 (PROPixx T-Scope Mode routines):
Datapixx('EnablePropixxTScope');
Datapixx('DisablePropixxTScope');
Datapixx('EnablePropixxTScopePrepRequest');
Datapixx('DisablePropixxTScopePrepRequest');
Datapixx('WritePropixxTScopePages', pageData, pageIndex [, nPages=1]);
Datapixx('SetPropixxTScopeSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, startPage=0] [, nPages=maxScheduleFrames]);
Datapixx('StartPropixxTScopeSchedule');
Datapixx('StopPropixxTScopeSchedule');
Datapixx('SetPropixxTScopeMode' [, mode=0]);
Datapixx('SetPropixxTScopeProgramAddress' [, addr=0]);
Datapixx('SetPropixxTScopeProgramOffsetPage', offset);
Datapixx('SetPropixxTScopeProgram', program);

% PROPixx 시선 연동 디스플레이 (Gaze Contingent Display, GCD) 모드 루틴:
Datapixx('EnablePropixxTScopeQuad');
Datapixx('DisablePropixxTScopeQuad');
Datapixx('EnablePropixxGcdShift');
Datapixx('DisablePropixxGcdShift');
Datapixx('EnablePropixxGcdShiftSubframe');
Datapixx('DisablePropixxGcdShiftSubframe');
Datapixx('EnablePropixxGcdShiftHardware');
Datapixx('DisablePropixxGcdShiftHardware');
Datapixx('EnableGcdShiftHardwareBridge');
Datapixx('DisableGcdShiftHardwareBridge');
Datapixx('SetGcdShiftHardwareMode', mode);
Datapixx('EnablePropixxSoftwareTestPatternLoad');
Datapixx('DisablePropixxSoftwareTestPatternLoad');
Datapixx('SetGcdShiftHardwareTransform', xGain, xOffset, yGain, yOffset);
Datapixx('SetPropixxSoftwareTestPatternLoadPage', page);

% 레지스터 캐시 읽기 및 쓰기 (Reading and writing register cache):
Datapixx('RegWr');
Datapixx('RegWrRd');
Datapixx('RegWrVideoSync');
Datapixx('RegWrRdVideoSync');
Datapixx('RegWrPixelSync', pixelSequence [, timeout=255]);
isTimeout = Datapixx('RegWrRdPixelSync', pixelSequence [, timeout=255]);

% 기타 루틴 (Miscellaneous Routines):
Datapixx('StopAllSchedules');
error = Datapixx('GetError');
Datapixx('ClearError');
Datapixx('Reset');
Datapixx('ResetAll');
```

`Datapixx`는 VPixx Technologies의 DataPixx 장치를 정밀하게 제어하기 위한 MEX 파일입니다. 수많은 함수를 포함하고 있으며, 목록을 보려면 `Datapixx`를 입력하십시오:

```matlab
Datapixx
```

특정 `Datapixx` 함수의 설명을 보려면 물음표 `"?"`를 붙이면 됩니다. 예를 들어 `'Open'`의 경우 다음 두 가지 동일한 형식 중 하나를 사용할 수 있습니다:

```matlab
Datapixx('Open?')
Datapixx Open?
```

대부분의 경우 이 함수를 직접 사용하기보다는 일반적인 작업을 더 편리하게 제어하고 실행할 수 있는 `PsychDataPixx()` 함수를 대신 사용합니다.

`Datapixx` 비디오 작업 설정에 대해서는 `Datapixx` 장치와 상호작용하는 여러 함수를 제공하는 `PsychImaging()`의 온라인 도움말을 확인하십시오.

DataPixx용 데모 및 기타 유용한 보조 함수의 개요를 보려면 `"help DatapixxToolbox"`를 입력하십시오.
