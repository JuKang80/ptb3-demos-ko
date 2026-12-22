# Screen('Preference')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-Preference
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('Preference')` 문서 전체 요약·재구성 (전역 환경설정 조회·변경 일반 문법 및 공식 페이지에 나열된 30개 환경설정 항목 시그니처·명시 기본값·옵션 요약). 단, 원문에 기본값이나 허용 옵션이 명시되지 않은 다수 항목의 구체적 값·효과, 대괄호 없는 인자의 조회 전용 호출 가능 여부, 공식 문서 `See also` 목록은 원문 미기재(`미확인`).

## 개요

`Screen('Preference')`는 Psychtoolbox의 전역 환경설정(preference)을 조회하거나 변경합니다. 원문 그대로 환경설정 값은 전역으로 적용되어 다시 변경할 때까지 해당 모듈의 모든 동작에 영향을 미칩니다(`"Get or set a Psychtoolbox preference.Preference settings are global - they affect all operations of a module until changed."`).

```matlab
oldPreferenceValue = Screen('Preference', preferenceName, [newPreferenceValue])
```

- **[역주]** 원문 첫 문장과 둘째 문장 사이 `"preference.Preference"`에 마침표 뒤 공백이 누락되어 있습니다.

## 환경설정 항목 요약 (총 30개)

공식 페이지에 나열된 30개 호출 형식을 기능별로 묶어 정리했습니다. 원문에 기본값이나 상수 목록이 직접 기재된 항목만 수치를 표시했습니다.

### 1. 텍스트·글꼴 설정

| 항목 (`preferenceName`) | 시그니처 및 원문 명시 옵션·기본값 |
|---|---|
| `TextAlphaBlending` | `oldEnableFlag = Screen('Preference', 'TextAlphaBlending', [enableFlag]);` |
| `DefaultFontSize` | `oldSize = Screen('Preference', 'DefaultFontSize', [fontSize]);` |
| `DefaultFontStyle` | `oldStyleFlag = Screen('Preference', 'DefaultFontStyle', [styleFlag]);` |
| `DefaultFontName` | `oldfontName = Screen('Preference', 'DefaultFontName', [fontName]);` |
| `DefaultTextYPositionIsBaseline` | `oldEnableFlag = Screen('Preference', 'DefaultTextYPositionIsBaseline', [enableFlag]);` |
| `TextAntiAliasing` | `oldEnableFlag = Screen('Preference', 'TextAntiAliasing', [enableFlag=-1 (System setting), 0 = Disable, 1 = Enable, 2 = EnableHighQuality]);` |
| `TextRenderer` | `oldEnableFlag = Screen('Preference', 'TextRenderer', [enableFlag=0 (Legacy OS-specific), 1 = HighQ OS-specific (Default), 2 = Linux renderer plugin]);` |
| `TextEncodingLocale` | `oldLocaleNameString = Screen('Preference', 'TextEncodingLocale', [newLocalenNameString]);` |

- **[역주]** `TextEncodingLocale` 시그니처의 인자명이 `newLocalenNameString`으로 표기되어 있으나 `Locale` 뒤에 `n`이 하나 더 들어간 오타입니다(정확한 표기는 `newLocaleNameString`). 또한 `DefaultFontName`의 반환 변수명만 `oldfontName`으로 소문자 `f`를 사용했습니다.

### 2. 동기화·타이밍·수직 귀선(vertical retrace) 설정

| 항목 (`preferenceName`) | 시그니처 및 원문 명시 옵션·기본값 |
|---|---|
| `SkipSyncTests` | `oldEnableFlag = Screen('Preference', 'SkipSyncTests', [enableFlag]);` |
| `SyncTestSettings` | `[maxStddev, minSamples, maxDeviation, maxDuration] = Screen('Preference', 'SyncTestSettings' [, maxStddev=0.001 secs][, minSamples=50][, maxDeviation=0.1][, maxDuration=5 secs]);` |
| `VBLTimestampingMode` | `oldMode = Screen('Preference', 'VBLTimestampingMode', [newmode]);` (**수직 귀선(vertical retrace)** 타임스탬핑 모드) |
| `VBLEndlineOverride` | `[oldVTOTAL, oldmaxVTOTALFactor] = Screen('Preference', 'VBLEndlineOverride' [, newVTOTAL=auto][, maxVTOTALFactor=1.25]);` |
| `SynchronizeDisplays` | `residuals = Screen('Preference', 'SynchronizeDisplays', syncMethod [, screenId]);` |

### 3. 그래픽스·호환성·디버깅·로그 설정

| 항목 (`preferenceName`) | 시그니처 및 원문 명시 옵션·기본값 |
|---|---|
| `FrameRectCorrection` | `oldEnableFlag = Screen('Preference', 'FrameRectCorrection', [enableFlag=1]);` |
| `VisualDebugLevel` | `oldLevel = Screen('Preference', 'VisualDebugLevel', level);` |
| `ConserveVRAM` | `oldMode = Screen('Preference', 'ConserveVRAM', mode);` — 결함이 있는 드라이버·하드웨어 우회용 플래그 (`help ConserveVRAMSettings` 참조) |
| `EmulateOldPTB` | `oldEnableFlag = Screen('Preference', 'EmulateOldPTB', [enableFlag]);` — 구 MacOS-9 Psychtoolbox 호환 모드 활성화 |
| `Enable3DGraphics` | `oldEnableFlags = Screen('Preference', 'Enable3DGraphics', [enableFlags]);` |
| `SuppressAllWarnings` | `oldEnableFlag = Screen('Preference', 'SuppressAllWarnings', [enableFlag]);` |
| `Verbosity` | `oldLevel = Screen('Preference', 'Verbosity' [,level]);` |
| `DebugMakeTexture` | `proc = Screen('Preference', 'DebugMakeTexture', enableDebugging);` |

- **[역주]** `ConserveVRAM` 안내 문장 원문에 `"Workaround flags to work around all kind of deficient drivers and hardware"`라고 쓰였으나 문법적으로는 `"all kinds of"`가 맞습니다.
- **[역주]** `DebugMakeTexture` 시그니처의 반환 변수명이 바로 위 `Process` 항목과 동일한 `proc`으로 기재되어 있으나, 실제 반환값의 의미는 본 원문에 설명되어 있지 않습니다.

### 4. 창·디스플레이·멀티미디어 설정

| 항목 (`preferenceName`) | 시그니처 및 원문 명시 옵션·기본값 |
|---|---|
| `WindowShieldingLevel` | `oldLevel = Screen('Preference', 'WindowShieldingLevel', [newLevel (0 = Behind all other windows - 2000 = In front of all other windows, the default)]);` |
| `ScreenToHead` | `oldMappings = Screen('Preference', 'ScreenToHead', screenId [, newHeadId, newCrtcId][, rank=0]);` |
| `DefaultVideocaptureEngine` | `oldMode = Screen('Preference', 'DefaultVideocaptureEngine', [newmode (0=Quicktime - unsupported, 1=LibDC1394-Firewire, 2=LibARVideo - unsupported, 3=[GStreamer](GStreamer))]);` |
| `OverrideMultimediaEngine` | `oldMode = Screen('Preference', 'OverrideMultimediaEngine', [newmode (0=Legacy-Quicktime - unsupported, 1=[GStreamer](GStreamer))]);` |

- **[역주]** `DefaultVideocaptureEngine`과 `OverrideMultimediaEngine` 항목의 원문 웹 페이지에서 Markdown 링크 구문 `[GStreamer](GStreamer)`가 정상 렌더링되지 않고 대괄호·소괄호가 원문 텍스트에 그대로 노출되어 있습니다.

### 5. 내부·모듈 메타정보 설정

| 항목 (`preferenceName`) | 시그니처 |
|---|---|
| `IgnoreCase` | `oldBool = Screen('Preference', 'IgnoreCase', [psych_bool]);` |
| `Tick0Secs` | `tick0Secs = Screen('Preference', 'Tick0Secs', tick0Secs);` |
| `PsychTableVersion` | `psychTableVersion = Screen('Preference', 'PsychTableVersion');` |
| `PsychTableCreator` | `mexFunctionName = Screen('Preference', 'PsychTableCreator');` |
| `Process` | `proc = Screen('Preference', 'Process', signature);` |

## 원문 미확인 사항

- 원문에 기본값이나 옵션 코드가 기재되지 않은 항목(`SkipSyncTests`, `VisualDebugLevel`, `VBLTimestampingMode`, `Verbosity`, `Enable3DGraphics`, `ConserveVRAM`, `SynchronizeDisplays`, `IgnoreCase` 등)의 세부 의미·허용값·기본값: `미확인`
- 대괄호 없이 인자가 표기된 항목(`Tick0Secs`, `Process`, `DebugMakeTexture`, `VisualDebugLevel`, `ConserveVRAM`, `SynchronizeDisplays` 등)에서 값 인자를 생략한 조회 전용 호출 가능 여부: `미확인`
- 본 페이지에 나열된 30개 외 추가 환경설정 항목 존재 여부 및 개별 항목 도움말 조회 방법: `미확인`
- 공식 문서 `See also` 관련 함수 목록(원문 공란): `미확인`

## 관련 함수

- `미확인` (공식 원문 `See also` 항목 공란; 본문에 `help ConserveVRAMSettings` 언급)
