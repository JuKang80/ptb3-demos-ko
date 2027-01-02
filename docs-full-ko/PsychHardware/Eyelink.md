# Eyelink — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink — SR-Research EyeLink 제어 메인 MEX 함수](../../docs/PsychHardware/Eyelink.md)

---

##### Psychtoolbox > Eyelink

이 함수는 Eyelink 툴박스의 메인 함수입니다.

### 사용법

```matlab
% 일반적인 안내를 보려면 다음을 입력하십시오:
help Eyelink

% 특정 Eyelink 함수에 대한 자세한 설명을 보려면 물음표 "?"를 붙이십시오.
% 예: 'Initialize'의 경우 다음 두 가지 동일한 형식 중 하나를 사용할 수 있습니다:
Eyelink('Initialize?')
Eyelink Initialize?
```

버그를 발견했다고 생각되면 포럼에 보고해 주십시오. 포럼은 https://psychtoolbox.org/ 를 참조하십시오.

#### Eyelink 연결 초기화 또는 종료

```matlab
[status =] Eyelink('Initialize' [, displayCallbackFunction])
[status =] Eyelink('InitializeDummy' [, displayCallbackFunction])
[status =] Eyelink('IsConnected')
[status =] Eyelink('SetAddress', ipaddress);
Eyelink('Shutdown')
oldlevel = Eyelink('Verbosity' [,level]);
Eyelink('TestSuite')
[status =] Eyelink('OpenFile', filename [, dontOpenExisting=0])
[status =] Eyelink('CloseFile')
[status =] Eyelink('ReceiveFile',['filename'], ['dest'], ['dest_is_path'])
[status =] Eyelink('SendFile', src, dest, dest_is_path)
```

#### Calibration (교정)

```matlab
[result =] Eyelink('StartSetup' [, stype=0])
[status = ] Eyelink('DriftCorrStart', x, y [,dtype=0][, dodraw=1][, allow_setup=0])
[result = ] Eyelink('ApplyDriftCorr')
[result, tx, ty] = Eyelink('TargetCheck')
[result = ] Eyelink('AcceptTrigger')
[result, messageString =] Eyelink('CalMessage')
```

#### 기록 시작·중지 및 데이터 획득

```matlab
[startrecording_error =] Eyelink('StartRecording' [,file_samples, file_events, link_samples, link_events] )
Eyelink('Stoprecording')
error = Eyelink('CheckRecording')
eyeused = Eyelink('EyeAvailable')
NewOrOld = Eyelink('NewFloatSampleAvailable')
sample = Eyelink('NewestFloatSample')
[sample, raw] = Eyelink('NewestFloatSampleRaw' [, eye])
type = Eyelink('GetNextDataType')
item = Eyelink('GetFloatData', type)
[item, raw] = Eyelink('GetFloatDataRaw', type [, eye])
[samples, events, drained] = Eyelink('GetQueuedData'[, eye])
```

#### Eyelink와의 통신을 위한 기타 함수

```matlab
result = Eyelink('ButtonStates')
[status =] Eyelink('Command', 'formatstring', [...])
[status =] Eyelink('Message', 'formatstring', [...])
[result =] Eyelink('SendKeyButton', code, mods, state)
[time =] Eyelink('TrackerTime')
[offset =] Eyelink('TimeOffset')
[status =] Eyelink('RequestTime')
[time =] Eyelink('ReadTime')
[mode =] Eyelink('TrackerMode')
[result, reply =] Eyelink('ReadFromTracker', VariableName)
```

#### 기타 Eyelink 함수

```matlab
[result =] Eyelink('WaitForModeReady', maxwait)
[result =] Eyelink('ImageModeDisplay')
mode = Eyelink('CurrentMode')
result = Eyelink('CalResult')
Eyelink('SetOfflineMode')
[version, versionString]  = Eyelink('GetTrackerVersion')
[time =] Eyelink('TrackerTime')
[offset =] Eyelink('TimeOffset')
[status] = Eyelink('ImageTransfer', imagePath [, xPosition=0][, yPosition=0][, width=0][, height=0][, trackerXPosition=0][, trackerYPosition=0][, xferoptions=0])
[status] = Eyelink('ImageTransfer', imageArray [, xPosition=0][, yPosition=0][, width=0][, height=0][, trackerXPosition=0][, trackerYPosition=0][, xferoptions=0])
[versionString] = Eyelink('EDKVersion')
```

#### Eyelink 속도(Velocity) 관련 함수

```matlab
[vel, acc, fsample]= Eyelink('CalculateOverallVelocityAndAcceleration' [, sample_model])
[vel,fsample] = Eyelink('CalculateVelocity' [,sample_model] )
[x_vel,y_vel,fsample] = Eyelink('CalculateVelocityXY' [,sample_model] )
```

### 개요 및 개발자 정보

OpenGL PsychToolbox용 EyelinkToolbox 버전입니다.
EyelinkToolbox는 다음 개발자들이 개발했습니다.

- Frans Cornelissen
- Enno Peters
- John Palmer
- Chris Burns
- Mario Kleiner
- Erik Flister
- Nuha Jabakhanji
- Brian Richardson
- Kurt Debono
- Marcus Johnson

EyelinkToolbox는 Octave와 MATLAB 환경에서 안구운동(eye-movement) 실험을 제작하고 SR-Research EyeLink 시선추적기(https://www.sr-research.com/)를 제어하는 데 사용할 수 있습니다.

이 툴박스는 PsychToolbox(https://psychtoolbox.org/)에 통합되어 있으며, 그래픽과 사운드 처리를 위해 PsychToolbox에서 제공하는 함수를 사용합니다.

Eyelink를 사용하려면 SR-Research 런타임 라이브러리도 함께 설치해야 하며, 해당 라이브러리는 위 웹사이트의 Support 섹션에서 다운로드할 수 있습니다.

사용 가능한 전체 함수 목록을 보려면 명령 창(command window)에 `"Eyelink"`를 입력하십시오. 특정 Eyelink 함수에 대한 설명을 보려면 명령 뒤에 물음표 `"?"`를 추가하십시오.

예를 들어 `'Initialize'`의 경우 다음 두 가지 동일한 형식 중 하나를 사용할 수 있습니다.

```matlab
Eyelink('Initialize?')
Eyelink Initialize?
```

`[optional arguments]`:
함수 목록의 대괄호(예: `[remport]`)는 행렬이 아니라 선택적 인자를 나타냅니다. 선택적 인자는 앞선 인자를 생략하지 않고 순서대로 지정해야 합니다.

시작하는 데 참고할 예제가 필요하다면 `EyelinkDemos` 폴더(`help EyelinkDemos`)를 확인하십시오.

이 툴박스에 대한 더 자세한 정보는 `EyelinkToolbox/contents.m`(`help EyelinkToolbox`) 파일에서 확인할 수 있습니다.

EyeLink Toolbox는 의존성 라이브러리를 제공하기 위해 EyeLink Developers Kit 설치가 필요합니다. SR-Research의 모든 지원 관련 정보와 소프트웨어 다운로드에 접근하려면 https://www.sr-support.com 에서 무료 사용자 계정을 등록하십시오.
