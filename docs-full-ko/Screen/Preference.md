# Screen('Preference') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-Preference
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('Preference') — 전역 환경설정 조회 및 변경](../../docs/Screen/Preference.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
oldPreferenceValue = Screen('Preference', preferenceName, [newPreferenceValue])
```

Psychtoolbox 환경설정(preference)을 조회하거나 설정합니다. 환경설정 값은 전역(global)으로 적용되며, 변경하기 전까지 해당 모듈의 모든 동작에 영향을 미칩니다.

```matlab
oldBool = Screen('Preference', 'IgnoreCase', [psych_bool]);
tick0Secs = Screen('Preference', 'Tick0Secs', tick0Secs);
psychTableVersion = Screen('Preference', 'PsychTableVersion');
mexFunctionName = Screen('Preference', 'PsychTableCreator');
proc = Screen('Preference', 'Process', signature);
proc = Screen('Preference', 'DebugMakeTexture', enableDebugging);
oldEnableFlag = Screen('Preference', 'TextAlphaBlending', [enableFlag]);
oldSize = Screen('Preference', 'DefaultFontSize', [fontSize]);
oldStyleFlag = Screen('Preference', 'DefaultFontStyle', [styleFlag]);
oldfontName = Screen('Preference', 'DefaultFontName', [fontName]);
oldEnableFlag = Screen('Preference', 'DefaultTextYPositionIsBaseline', [enableFlag]);
oldEnableFlag = Screen('Preference', 'TextAntiAliasing', [enableFlag=-1 (시스템 설정), 0 = 비활성화, 1 = 활성화, 2 = EnableHighQuality]);
oldEnableFlag = Screen('Preference', 'TextRenderer', [enableFlag=0 (레거시 OS별 렌더러), 1 = HighQ OS별 렌더러(기본값), 2 = Linux 렌더러 플러그인]);
oldLocaleNameString = Screen('Preference', 'TextEncodingLocale', [newLocalenNameString]);
oldEnableFlag = Screen('Preference', 'SkipSyncTests', [enableFlag]);
[maxStddev, minSamples, maxDeviation, maxDuration] = Screen('Preference', 'SyncTestSettings' [, maxStddev=0.001 secs][, minSamples=50][, maxDeviation=0.1][, maxDuration=5 secs]);
oldEnableFlag = Screen('Preference', 'FrameRectCorrection', [enableFlag=1]);
oldLevel = Screen('Preference', 'VisualDebugLevel', level);
```

각종 결함이 있는 드라이버와 하드웨어를 우회하기 위한 워크어라운드(workaround) 플래그입니다. 각 설정과 효과는 `'help ConserveVRAMSettings'`를 참고하십시오.

```matlab
oldMode = Screen('Preference', 'ConserveVRAM', mode);
```

호환성 모드를 활성화하여 구형 MacOS-9 Psychtoolbox처럼 동작하도록 시도합니다.

```matlab
oldEnableFlag = Screen('Preference', 'EmulateOldPTB', [enableFlag]);
```

```matlab
oldEnableFlags = Screen('Preference', 'Enable3DGraphics', [enableFlags]);
oldEnableFlag = Screen('Preference', 'SuppressAllWarnings', [enableFlag]);
oldMode = Screen('Preference', 'VBLTimestampingMode', [newmode]);
[oldVTOTAL, oldmaxVTOTALFactor] = Screen('Preference', 'VBLEndlineOverride' [, newVTOTAL=auto][, maxVTOTALFactor=1.25]);
oldMode = Screen('Preference', 'DefaultVideocaptureEngine', [newmode (0=Quicktime - 미지원, 1=LibDC1394-Firewire, 2=LibARVideo - 미지원, 3=GStreamer)]);
oldMode = Screen('Preference', 'OverrideMultimediaEngine', [newmode (0=Legacy-Quicktime - 미지원, 1=GStreamer)]);
oldLevel = Screen('Preference', 'WindowShieldingLevel', [newLevel (0 = 다른 모든 창 뒤 - 2000 = 다른 모든 창 앞, 기본값)]);
residuals = Screen('Preference', 'SynchronizeDisplays', syncMethod [, screenId]);
oldMappings = Screen('Preference', 'ScreenToHead', screenId [, newHeadId, newCrtcId][, rank=0]);
oldLevel = Screen('Preference', 'Verbosity' [,level]);
```

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
