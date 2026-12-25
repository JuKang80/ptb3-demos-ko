# Screen('HookFunction')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-HookFunction
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `Screen('HookFunction')` 문서 전체 요약·재구성 (훅 체인 개념 및 일반 주의사항, 조회·디버깅·슬롯 추가/삽입/삭제·활성화/초기화 하위 명령, 프록시 `ImagingMode`, `SetDisplayBufferTextures`/`GetDisplayBufferTextures`/`ImportDisplayBufferInteropMemory`, `SetOneshotFlipFlags`/`SetOneshotFlipResults`, `SetWindowBackendOverrides`, `SetHDRScalingFactors`, `WindowColorGamut`). 단, `'ListAll'`로 출력되는 전체 훅 이름 목록, `InsertAtXXXYYY`의 전체 유형 지정자 목록, `fevalstring` 매크로 치환 키 및 `builtincmd` 목록, `ImportDisplayBufferInteropMemory` 선택 인자 기본값 및 `SetHDRScalingFactors`의 HDR 창 기본값은 원문 미기재(`미확인`).

## 개요

`Screen('HookFunction')`은 `Screen` 처리 훅 체인(processing hook chains)을 관리하는 고급 함수입니다.

```matlab
[ret1, ret2, ...] = Screen('HookFunction', windowPtr, 'Subcommand', 'HookName', arg1, arg2, ...);
```

- 훅 체인은 일반 처리나 고속 영상 처리를 위한 플러그인으로 Psychtoolbox 동작을 확장하는 메커니즘입니다.
- 서드파티 특수 반응 수집 장치·자극 표시 장치와의 원활한 연동 및 최신 그래픽 하드웨어의 대용량 연산 대역폭을 활용한 고성능 영상 처리를 지원합니다(상세 안내는 `help PsychGLImageProcessing` 참고).
- **창별 독립 구성**: 훅 체인은 **온스크린 창**마다 개별적으로 유지되므로, 각 창이 서로 다른 구성과 활성화 상태를 가질 수 있습니다.
- **사용 전 필수 학습**: 추측으로 사용하기에는 매우 복잡하므로, 사용 전 `help PsychGLImageprocessing`(원문 표기), `PsychDocumentation` 폴더, 그리고 Wiki의 영상 처리 파이프라인 문서를 모두 읽어야 합니다.
- **[역주]** 원문 도입부 및 일반 주의사항에 다음 오타·표기 오류가 있습니다: (1) `"PTBs behaviour"`, `"graphics hardwares huge computational bandwidth"`에서 소유격 아포스트로피가 누락되었습니다(`PTB's`, `hardware's`). (2) 목적어 없는 `"allow to interface"`, `"allow to perform"` 및 불가산명사 복수형 `"more infos"`가 사용되었습니다. (3) 상단에서는 `'help PsychGLImageProcessing'`(대문자 `P`), 하단에서는 `'help PsychGLImageprocessing'`(소문자 `p`)으로 대소문자가 혼용되었습니다. (4) 마지막 문장 `"Its way to complex"`는 `It's way too complex`의 오타 2건을 포함합니다.

## 1. 훅 체인 조회 및 디버깅

### `'ListAll'` / `'Dump'` / `'DumpAll'`

- `Screen('HookFunction', [windowPtr], 'ListAll');`
  - 지원되는 모든 `'HookName'` 훅 지점과 간단한 요약을 MATLAB 콘솔에 사람이 읽기 쉬운 형식으로 출력합니다. `windowPtr`은 선택적이며, 생략하거나 빈 `[]`를 넘기면 구현된 모든 체인을 출력합니다.
- `Screen('HookFunction', windowPtr, 'Dump', hookname);`
  - 지정한 훅 체인(`hookname`) 전체를 MATLAB 콘솔에 출력합니다(디버깅용).
- `Screen('HookFunction', windowPtr, 'DumpAll');`
  - 지정한 **온스크린 창** `windowPtr`의 모든 훅 체인을 MATLAB 콘솔에 출력합니다(디버깅용).

### `'Query'`

```matlab
[slot, idstring, blittercfg, voidptr, glslid, luttexid, insertString] = ...
    Screen('HookFunction', windowPtr, 'Query', hookname, slotnameOrIndex);
```

특정 훅 체인(`hookname`, 예: 스테레오 처리 체인 `'StereoCompositingBlit'`) 안의 특정 슬롯 정보를 조회합니다. `slotnameOrIndex`는 슬롯 기호 이름(추가 시 부여한 이름 또는 `'StereoCompositingShader'` 같은 내장 **셰이더**의 시스템 이름) 또는 **`0`부터 시작하는 인덱스**입니다.

| 반환값 (모두 선택적) | 의미 및 미할당 시 값 |
|---|---|
| `slot` | 체인 내 해당 슬롯 인덱스 (존재하지 않으면 `-1`) |
| `idstring` | 슬롯의 기호 이름 (미할당 시 `'NONE'`) |
| `blittercfg` | 슬롯 유형에 따른 파라미터 문자열 (미할당 시 `'NONE'`) |
| `voidptr` | 할당된 C 콜백 함수의 메모리 포인터(`double` 인코딩, 없으면 `0`) |
| `glslid` | GPU 영상 처리용 OpenGL GLSL **셰이더** 객체의 숫자 핸들 (없으면 `0`) |
| `luttexid` | 첫 번째로 할당된 룩업 **텍스처**의 OpenGL **텍스처** 핸들 (없으면 `0`) |
| `insertString` | 슬롯 삭제 후 원래 위치에 재삽입할 때 사용하는 하위 명령 문자열 |

- **[역주]** 원문 `'Query'` 설명에 `"like , e.g.,"`(쉼표 앞 불필요한 공백) 및 `"dependent of slot type"`(`dependent on`이 맞음) 표기가 있으며, 본문 설명 순서(`slot`, `glslid`, `luttexid`, `voidptr`, `blittercfg`, `idstring`, `insertString`)가 시그니처 반환 순서와 다릅니다.

## 2. 슬롯 추가·삽입·삭제 및 체인 제어

| 하위 명령 | 호출 구문 및 핵심 동작 |
|---|---|
| `'AppendShader'` / `'PrependShader'` | `Screen('HookFunction', windowPtr, 'AppendShader' \| 'PrependShader', hookname, idString, glslid [, blittercfg] [, luttexid1]);`<br>유효한 GLSL **셰이더** 프로그램(`glslid`), 선택적 설정 문자열(`blittercfg`), 룩업 테이블용 OpenGL **텍스처** 핸들(`luttexid1`) 슬롯을 체인 끝/시작에 추가. PTB가 체인 끝에 특수 슬롯을 추가할 수 있으므로 **Append보다 Prepend 권장** |
| `'AppendCFunction'` / `'PrependCFunction'` | `Screen('HookFunction', windowPtr, 'AppendCFunction' \| 'PrependCFunction', hookname, idString, voidfunctionptr);`<br>`double`로 인코딩된 함수 메모리 포인터(`voidfunctionptr`)로 C 함수 연결. 포인터 인코딩과 요구사항이 까다로워 **전문 개발자 전용** |
| `'AppendMFunction'` / `'PrependMFunction'` | `Screen('HookFunction', windowPtr, 'AppendMFunction' \| 'PrependMFunction', hookname, idString, fevalstring);`<br>MATLAB/Octave `feval()`로 실행되는 함수 호출 문자열 추가(반환값 금지, 일부 특수 이름은 PTB가 내부 설정으로 매크로 치환). **경고**: 호출 함수 내부에서 `Screen()` 명령 호출 금지(`Screen`은 재진입 불가 → 미정의 동작 또는 충돌) |
| `'AppendBuiltin'` / `'PrependBuiltin'` | `Screen('HookFunction', windowPtr, 'AppendBuiltin' \| 'PrependBuiltin', hookname, idString, builtincmd);`<br>PTB 내장 함수 `builtincmd` 호출 추가 |
| `'InsertAtXXXYYY'` | `Screen('HookFunction', windowPtr, 'InsertAtXXXYYY', ...);`<br>숫자 슬롯 인덱스 `XXX`에 유형 지정자 `YYY`로 슬롯 삽입 (예: `'UserDefinedBlit'` 훅 인덱스 `4`에 내장 함수 삽입 시 `'InsertAt4Builtin'`) |
| `'Remove'` | `Screen('Hookfunction', windowPtr, 'Remove', hookname, slotindex);` (원문 표기)<br>`slotindex` 위치 슬롯 제거(뒤 슬롯들은 1칸씩 앞으로 이동) |
| `'Enable'` / `'Disable'` | `Screen('HookFunction', windowPtr, 'Enable' \| 'Disable', hookname);`<br>훅 체인 활성화/비활성화. PTB가 직접 초기화·활성화하는 일부 내부 체인(예: 스테레오 체인)을 제외하면 기본적으로 비활성화되며 비활성 체인은 실행되지 않음 |
| `'Reset'` | `Screen('HookFunction', windowPtr, 'Reset', hookname);`<br>체인의 모든 슬롯을 삭제해 시작 상태로 초기화(드물게 필요) |

- **[역주]** 원문에 다음 오기·불일치가 있습니다: (1) `'AppendShader'`·`'PrependShader'` 시그니처에서 `[luttexid1]` 앞 쉼표가 빠져 있고 본문에서는 `luttexid`로 표기해 인자명이 다르며, `'PrependShader'` 시그니처는 `hookname idString` 사이 쉼표도 누락되었습니다. (2) `'AppendMFunction'` 본문의 `"Matlabs or Octaves feval()"`에서 소유격 아포스트로피가 누락되었습니다. (3) `'Remove'` 시그니처에 `Screen('Hookfunction', ...)`처럼 소문자 `f`가 쓰였고, `'Reset'` 설명에 비표준 부사 `"Seldomly"`(`Seldom`)가 사용되었습니다.

## 3. 프록시 창 및 출력 버퍼 텍스처·외부 메모리 Interop

### `'ImagingMode'`

```matlab
oldImagingMode = Screen('HookFunction', proxyPtr, 'ImagingMode' [, imagingMode]);
```

- 주로 `Screen('TransformTexture')`용 영상 처리 연산을 정의하는 프록시 창(`proxyPtr`)의 `imagingMode` 플래그를 조회하거나 변경하고 이전 모드를 반환합니다.

### `'SetDisplayBufferTextures'` 및 `'GetDisplayBufferTextures'`

```matlab
[leftglHandle, rightglHandle, glTextureTarget, format, multiSample, width, height] = ...
    Screen('HookFunction', windowPtr, 'SetDisplayBufferTextures' [, hookname][, leftglHandle][, rightglHandle][, glTextureTarget][, format][, multiSample][, width][, height][, deleteOldTexturesIfPossible=0]);

[leftglHandle, rightglHandle, glTextureTarget, format, multiSample, width, height, leftFboId, rightFboId] = ...
    Screen('HookFunction', windowPtr, 'GetDisplayBufferTextures');
```

- **`'SetDisplayBufferTextures'`**: 영상 처리 파이프라인 최종 출력 컬러 버퍼의 외부 백킹 **텍스처**와 파라미터를 교체하고 이전 값들을 반환합니다(생략한 인자는 기존 값 유지).
  - **필수 조건**: `imagingMode`에 `kPsychNeedFinalizedFBOSinks`와 `kPsychUseExternalSinkTextures`가 설정되어 있어야 합니다.
  - **제약 사항**: 프레임버퍼 불완전(framebuffer incomplete) 상태를 만드는 설정은 실패하며 기존 설정 복구를 시도합니다. 멀티샘플 ↔ 단일샘플 백킹 **텍스처** 간 전환 및 `multiSample` 수 변경은 허용되지 않습니다. 최종 `imagingMode`에 `kPsychSinkIsMSAACapable`이 있으면 멀티샘플(`GL_TEXTURE_2D_MULTISAMPLE`), 없으면 단일샘플 비-2의 거듭제곱 **텍스처**(`GL_TEXTURE_2D`)를 제공해야 합니다(구현에 따라 MSAA 렌더링 후 내부 resolve 수행 가능).
  - **주요 인자**: `hookname`(현재 무시), `leftglHandle`(stereoMode `12` 좌안 또는 모노 **텍스처** 핸들), `rightglHandle`(stereoMode `12` 우안, 모노 시 무시), `glTextureTarget`(`GL_TEXTURE_2D` 또는 `GL_TEXTURE_2D_MULTISAMPLE`), `format`(프레임버퍼 렌더링 가능한 OpenGL 내부 형식, 예: `GL_RGBA`), `multiSample`(단일샘플 `0`, 멀티샘플 `> 0`), `width`/`height`(픽셀·텍셀 크기), `deleteOldTexturesIfPossible`(기본값 `0`; `1`이면 안전할 때 이전 **텍스처**를 삭제해 메모리를 절약하지만, 반환된 기존 핸들이 무효화되거나 버퍼 공유 해제 후 오래된(stale) 값이 될 수 있음).
- **`'GetDisplayBufferTextures'`**: 영상 처리 파이프라인 활성 상태에서 내부 관리 및 외부 주입 최종 출력 백킹 **텍스처** 정보와 OpenGL 프레임버퍼 ID(`leftFboId`, `rightFboId`)를 조회합니다.
  - **주의**: 내부 생성 **텍스처**(`kPsychUseExternalSinkTextures` 미설정)의 핸들은 **읽기 전용**으로 간주해야 하며, 바인딩해 샘플링·읽기만 허용되고 수정은 절대 금지됩니다.
- **[역주]** 원문 `'SetDisplayBufferTextures'` 설명에 `"ie.,"`(`i.e.,`) 오기가 있습니다.

### `'ImportDisplayBufferInteropMemory'` (실험적 API)

```matlab
Screen('HookFunction', windowPtr, 'ImportDisplayBufferInteropMemory' [, hookname][, viewId=0][, interopMemObjectHandle][, allocationSize][, formatSpec][, tilingMode][, memoryOffset][, width][, height][, interopSemaphoreHandle]);
```

- **경고**: 실험적·불안정 API로 예고 없이 하위 비호환 변경이 발생할 수 있습니다.
- `kPsychNeedFinalizedFBOSinks` 설정 또는 이를 암묵적으로 설정하는 `stereoMode 12`가 활성화된 상태에서, OpenGL 외부 메모리 객체 확장을 이용해 Vulkan GPU+드라이버 등 외부 에이전트의 백킹 메모리를 파이프라인 최종 출력 컬러 버퍼 **텍스처**에 연결합니다.
- **인자**: `hookname`(현재 무시), `viewId`(기본값 `0` = 좌안/모노, `1` = stereoMode `12` 우안), `interopMemObjectHandle`(OS별 외부 메모리 핸들), `allocationSize`(바이트 크기), `formatSpec`(`0` = `GL_RGBA8`, `1` = `GL_RGB10A2`, `2` = `GL_RGBA16F`, `3` = `GL_RGBA16`), `tilingMode`(`0` = Linear 비타일, `1` = Tiled), `memoryOffset`(바이트 오프셋), `width`/`height`(픽셀), `interopSemaphoreHandle`(제공 시 OpenGL 렌더링 완료마다 해당 OpenGL 세마포어 시그널).
- **[역주]** 원문에 `"implicitely"`(`implicitly` 오타), `"memory oject"`(`object` 오타), `"Iow."`(`In other words` 비표준 약어), 목적어 없는 `"allows to render"`가 있습니다.

## 4. `Flip`·백엔드·HDR·색역 재정의

### `'SetOneshotFlipFlags'` 및 `'SetOneshotFlipResults'`

```matlab
Screen('HookFunction', windowPtr, 'SetOneshotFlipFlags' [, hookname], flipFlags);
Screen('HookFunction', windowPtr, 'SetOneshotFlipResults' [, hookname], VBLTimestamp [, StimulusOnsetTime=VBLTimestamp][, Missed=0][, Beampos=-1]);
```

- **`'SetOneshotFlipFlags'`**: 다음 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')`에 1회 적용할 특수 플래그를 지정합니다(`hookname`은 현재 무시되므로 `''` 또는 `[]` 전달). 적용 후 자동 초기화되지만 `kPsychDontAutoResetOneshotFlags`를 함께 전달하면 자동 초기화를 막습니다.
  - 구현된 플래그: `kPsychSkipVsyncForFlipOnce`, `kPsychSkipTimestampingForFlipOnce`, `kPsychSkipSwapForFlipOnce`, `kPsychSkipWaitForFlipOnce`, `kPsychDontAutoResetOneshotFlags`.
- **`'SetOneshotFlipResults'`**: 다음 `Screen('Flip')` / `Screen('AsyncFlipBegin')`이 반환할 타임스탬프와 결과 값을 외부 값으로 재정의합니다(`hookname`은 `''` 또는 `[]`). 사전에 `'SetOneshotFlipFlags'`로 최소 `kPsychSkipTimestampingForFlipOnce`를 설정해 내부 타임스탬프 측정을 억제해야 합니다. 주로 `'PreSwapbuffersOperations'` 훅 체인 내부에서 외부 디스플레이 클라이언트나 외부 타임스탬프 장치의 **자극 시작 시점**을 주입하는 데 쓰입니다.
  - `VBLTimestamp`: `Flip` 완료의 **수직 귀선(vertical retrace)** 타임스탬프(또는 의미상 동등한 값).
  - `StimulusOnsetTime` (선택, 생략 시 `VBLTimestamp`): 실제 **자극 시작 시점**(`StimulusOnsetTime >= VBLTimestamp` 필수).
  - `Missed` (선택, 기본값 `0`): 마감 누락 추정치.
  - `Beampos` (선택, 기본값 `-1`): `Flip` 완료 시 빔 위치.

### `'SetWindowBackendOverrides'`

```matlab
Screen('HookFunction', windowPtr, 'SetWindowBackendOverrides' [, hookname][, pixelSize][, refreshInterval][, proj]);
```

윈도우 시스템 대신 백엔드 클라이언트가 제공하는 창 속성을 재정의합니다(`hookname`은 `''` 또는 `[]`).

- `pixelSize`: `Screen('PixelSize', windowPtr)`가 반환할 순 색심도(net color depth).
- `refreshInterval`: 초 단위 비디오 리프레시 간격. 변환을 거쳐 `Screen('NominalFramerate')`, `Screen('Framerate')`, `Screen('GetFlipInterval')` 반환값에 반영됩니다.
- `proj`: 2D 그리기 투영 행렬 재정의 — `[]` = 변경 없음, `1` = 재정의 비활성화, `4x4` 행렬 = 모노 모드, `4x4x2` 행렬 = 스테레오 모드(`(:,:,1)` 좌안, `(:,:,2)` 우안).
- **[역주]** 원문에서 `Screen('NominalFramerate')`, `Screen('Framerate')`로 소문자 `r`을 사용했으나, 실제 공식 하위 명령 표기는 `Screen('NominalFrameRate')`, `Screen('FrameRate')`입니다.

### `'SetHDRScalingFactors'`

```matlab
[maxSDRToHDRScaleFactor, normalizedToHDRScaleFactor] = ...
    Screen('HookFunction', windowPtr, 'SetHDRScalingFactors' [, hookname][, maxSDRToHDRScaleFactor][, normalizedToHDRScaleFactor]);
```

SDR 또는 HDR 색 값을 창의 선형 HDR 색상 범위와 단위로 매핑하는 스케일링 인자를 조회·설정합니다.

- `maxSDRToHDRScaleFactor`: SDR 최대 입력값(`Screen('MakeTexture')`의 `uint8` `255` 또는 SDR 동영상 프레임 최대 성분값)을 매핑할 출력값. 예: Nit 단위 프레임버퍼에서 `80`을 지정하면 SDR 최대 강도가 표준 최대치인 `80` Nits에 매핑됩니다.
- `normalizedToHDRScaleFactor`: HDR 동영상의 정규화 선형 `0.0`–`1.0` 강도를 최대 HDR 강도로 매핑하는 인자. 예: Nit 단위 프레임버퍼에서 HDR10/HDR10+/DolbyVision 표준 최대치 `10000` Nits에 맞추려면 `10000`, `80` Nits 배수 단위 프레임버퍼에서는 `125`(= `10000` Nits). 또한 HDR 동영상을 SDR 창에 표시할 때 간이 톤매핑에도 쓰이며, 시작 기본값은 `0`–`500` Nits 입력을 `0`–`1` 범위로 매핑합니다.
- **[역주]** 원문에 `"a SDR movie"` / `"a SDR window"`(`an SDR`이 맞음)와 `"in this scale to upscale"`(문맥상 `in this case`의 오기로 보임) 표현이 있습니다.

### `'WindowColorGamut'`

```matlab
colorGamut = Screen('HookFunction', windowPtr, 'WindowColorGamut' [, hookname][, colorGamut]);
```

- **온스크린 창**의 색역(color gamut) 설정을 조회하거나 재할당합니다(`hookname`은 `''` 또는 `[]`).
- `colorGamut`은 **`2x4` 행렬**로, `1`~`3`열에 R·G·B 원색의 CIE-1931 2D 색도 좌표를, `4`열에 백색점(white-point) 좌표를 인코딩합니다.
- 기본값은 **모든 원소가 `0`인 행렬**(미할당 상태, 문맥에 따른 기본값 사용)입니다.
- 현재는 `pixelFormat 11`(예: HDR 재생) 동영상 재생 시에만 사용되어 동영상 원본 색역에서 창 색역으로 색 공간 변환을 수행합니다. 재생 시작 전 `'WindowColorGamut'`을 호출하지 않으면 HDR 창은 **`BT-2020`**, SDR 창은 **`BT-709`** 색역이 자동 선택됩니다.

## 원문 미확인 사항

- `'ListAll'`로 출력되는 전체 `HookName` 목록과 `'InsertAtXXXYYY'`에서 지원하는 전체 유형 지정자(`YYY`) 목록: `미확인`
- `'AppendMFunction'` / `'PrependMFunction'`의 `fevalstring`에서 매크로 치환되는 특수 이름 목록과 `'AppendBuiltin'` / `'PrependBuiltin'`의 전체 `builtincmd` 목록: `미확인`
- `'ImportDisplayBufferInteropMemory'`에서 `viewId` 외 선택 인자 생략 시 기본값과 `interopMemObjectHandle`·`interopSemaphoreHandle`의 OS별 핸들 전달 형식: `미확인`
- `'SetHDRScalingFactors'`의 HDR 창 기본 `maxSDRToHDRScaleFactor` 및 `normalizedToHDRScaleFactor` 수치(SDR 창 `0`–`500` Nits→`0`–`1` 매핑 예시 외): `미확인`

## 관련 함수

- 원문 하단 `###See also:` 목록이 비어 있습니다(`미확인`). (본문에서 `PsychGLImageProcessing`, `Screen('TransformTexture')`, `Screen('Flip')`, `Screen('AsyncFlipBegin')`, `Screen('MakeTexture')`, `Screen('PixelSize')`, `Screen('NominalFrameRate')`, `Screen('FrameRate')`, `Screen('GetFlipInterval')` 언급)
- **[역주]** 원문 하단 `"###See also:"`에서 `#` 뒤 공백 누락으로 Markdown 제목이 렌더링되지 않고 원문 그대로 노출되어 있습니다.
