# Screen('HookFunction') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-HookFunction
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('HookFunction') — 영상 처리 훅 체인 관리 및 출력 재정의](../../docs/Screen/HookFunction.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[ret1, ret2, ...] = Screen('HookFunction', windowPtr, 'Subcommand', 'HookName', arg1, arg2, ...);
```

`Screen` 처리 훅 체인(processing hook chains)을 관리합니다. 훅 체인은 범용 처리나 고속 영상 처리를 위한 플러그인으로 PTB의 동작을 확장하는 수단입니다. 이를 통해 특수한 서드파티 반응 수집 장치나 자극 제시 장치와 PTB를 매끄럽게 연동할 수 있습니다. 또한 최신 그래픽 하드웨어의 막대한 연산 대역폭을 활용하여 고성능 영상 처리를 수행할 수 있습니다. 자세한 내용은 `'help PsychGLImageProcessing'`을 읽어 보십시오.

### 하위 명령과 문법 (Subsubcommands and their syntax)

```matlab
Screen('HookFunction', [windowPtr], 'ListAll');
```

지원되는 모든 `'HookName'` 훅 지점 목록과 각 훅의 역할을 담은 간단한 요약을 사람이 읽기 쉬운 형식으로 MATLAB 콘솔에 출력합니다. 코딩 시 참고 자료로 유용합니다. `'windowPtr'` 인자는 선택 사항입니다. 생략(빈 대괄호 `[]`로 대체)하면 구현된 모든 체인을 출력합니다.

```matlab
[slot idstring blittercfg voidptr glslid luttexid insertString] = Screen('HookFunction', windowPtr, 'Query', hookname, slotnameOrIndex);
```

특정 훅 처리 체인의 특정 명령 슬롯에 대한 정보를 조회합니다. `'hookname'`은 조회할 체인의 이름입니다(예: 스테레오 처리 체인의 경우 `'StereoCompositingBlit'`). 사용 가능한 모든 처리 훅 목록과 간단한 도움말을 출력하려면 `'ListAll'` 하위 명령을 사용하십시오. `'slotnameOrIndex'`는 요청할 슬롯의 기호 이름 또는 훅 체인 내 인덱스입니다. 인덱스는 `0`부터 시작합니다. 슬롯 이름은 `'Append'` 또는 `'Prepend'` 명령으로 처리 슬롯을 추가할 때 지정할 수 있으며, 스테레오 처리에 필요한 내장 셰이더의 `'StereoCompositingShader'`처럼 시스템이 할당한 이름일 수도 있습니다.

반환 인자는 모두 선택 사항입니다. `'slot'`은 조회한 하위 함수가 할당된 체인 내 해당 이름 슬롯의 인덱스이며, 체인에 해당 슬롯이 존재하지 않으면 `-1`입니다. `'glslid'`는 슬롯에 GPU 영상 처리용 GLSL 셰이더가 들어 있는 경우 OpenGL GLSL 셰이더 객체의 숫자 핸들이며, 그렇지 않으면 `0`입니다. `'luttexid'`는 첫 번째로 할당된 룩업 텍스처(lookup texture)의 OpenGL 텍스처 핸들이며, 할당되지 않았으면 `0`입니다. `'voidptr'`는 이 슬롯에 C 콜백 함수가 할당된 경우 해당 함수의 메모리 포인터(`double`로 인코딩됨)이며, 그렇지 않으면 `0`입니다. `'blittercfg'`는 슬롯 유형에 따라 의미가 달라지는 매개변수 문자열이거나, 할당되지 않은 경우 `'NONE'` 문자열입니다. `'idstring'`은 이 슬롯에 할당된 기호 이름이며, 할당되지 않았으면 `'NONE'`입니다. `'insertString'`은 이 슬롯을 삭제한 뒤 원래 위치에 다시 삽입할 때 사용할 하위 명령 문자열입니다.

```matlab
Screen('HookFunction', windowPtr, 'AppendShader', hookname, idString, glslid [, blittercfg] [luttexid1]);
```

훅 처리 체인 `'hookname'`의 끝에 새 명령 슬롯을 추가하고, 나중에 `'Query'` 명령으로 조회할 수 있도록 기호 이름 `'idString'`을 부여합니다. `'glslid'`는 GPU에 적용할 알고리즘을 정의하는 유효한 GLSL 프로그램 객체의 이름(핸들)이어야 합니다. `'blittercfg'`는 셰이더용 설정 명령을 담은 선택적 문자열입니다. `'luttexid'`는 셰이더의 룩업 테이블(lookup table)을 인코딩하는 데 사용되는 OpenGL 텍스처의 선택적 핸들입니다.

```matlab
Screen('HookFunction', windowPtr, 'PrependShader', hookname idString, glslid [, blittercfg] [luttexid1]);
```

`'AppendShader'`와 동일하지만 셰이더 슬롯을 훅 체인의 맨 앞에 추가합니다. PTB 자체가 체인 끝에 특수 슬롯을 추가할 수 있으므로, 슬롯을 뒤에 추가(append)하기보다는 앞에 추가(prepend)하는 것을 권장합니다.

```matlab
Screen('HookFunction', windowPtr, 'AppendCFunction', hookname, idString, voidfunctionptr);
Screen('HookFunction', windowPtr, 'PrependCFunction', hookname, idString, voidfunctionptr);
```

C에서 호출 가능한 함수를 체인에 연결합니다. `voidfunctionptr`은 메모리 상의 함수 포인터를 인코딩한 `double` 값입니다. 포인터 인코딩과 함수에 대한 요구 사항이 단순하지 않으므로, 이는 전문 개발자 전용 기능입니다!

```matlab
Screen('HookFunction', windowPtr, 'AppendMFunction', hookname, idString, fevalstring);
Screen('HookFunction', windowPtr, 'PrependMFunction', hookname, idString, fevalstring);
```

MATLAB에서 호출 가능한 함수를 체인에 추가합니다. `'fevalstring'`은 함수 호출 문자열로, MATLAB 또는 Octave의 `feval()` 함수에 전달되어 평가되므로 해당 함수에서 정상 동작해야 합니다. 반환 인자를 반환해서는 안 됩니다. 문자열 안의 일부 특수 이름은 PTB가 내부 설정값으로 치환합니다(매크로 치환처럼 생각하십시오). 주의: 호출된 함수 안에서는 어떠한 `Screen()` 명령도 호출해서는 안 됩니다. 그렇지 않으면 정의되지 않은 동작이나 충돌(crash)이 발생할 가능성이 높습니다 — `Screen`은 재진입(reentrant)을 지원하지 않습니다!

```matlab
Screen('HookFunction', windowPtr, 'AppendBuiltin', hookname, idString, builtincmd);
Screen('HookFunction', windowPtr, 'PrependBuiltin', hookname, idString, builtincmd);
```

PTB 내장 함수 `'builtincmd'`에 대한 호출을 추가합니다.

다음 형식으로 특정 슬롯 인덱스에 훅 함수를 삽입할 수도 있습니다.

```matlab
Screen('HookFunction', windowPtr, 'InsertAtXXXYYY', ...);
```

여기서 `XXX`는 숫자 슬롯 ID이고 `YYY`는 유형 지정자입니다. 예: `'UserDefinedBlit'` 훅의 인덱스 4에 Builtin 함수를 삽입하는 경우:

```matlab
Screen('HookFunction', windowPtr, 'InsertAt4Builtin', 'UserDefinedBlit', ...);
```

```matlab
Screen('Hookfunction', windowPtr, 'Remove', hookname, slotindex);
```

훅 체인 `'hookname'`에서 인덱스 `'slotindex'` 위치의 슬롯을 제거합니다. 그 뒤에 있던 슬롯들은 앞으로 한 칸씩 이동합니다.

```matlab
Screen('HookFunction', windowPtr, 'Enable', hookname);
Screen('HookFunction', windowPtr, 'Disable', hookname);
```

특정 훅 체인을 활성화하거나 비활성화합니다. 스테레오 알고리즘 체인 등 PTB 자체가 초기화하고 활성화하는 일부 내부 체인을 제외하면, 모든 체인은 사용자가 활성화하기 전까지 비활성 상태입니다. 비활성화된 체인은 처리되지 않습니다.

```matlab
Screen('HookFunction', windowPtr, 'Reset', hookname);
```

처리 훅 체인을 초기화합니다. 모든 슬롯이 삭제되어 체인이 시작 시점 상태로 재설정됩니다. 드물게만 필요합니다.

```matlab
Screen('HookFunction', windowPtr, 'Dump', hookname);
```

훅 `'hookname'`의 전체 체인을 사람이 읽기 쉬운 형식으로 MATLAB 콘솔에 출력합니다. 디버깅에 유용합니다.

```matlab
Screen('HookFunction', windowPtr, 'DumpAll');
```

지정한 온스크린 창 `'windowPtr'`의 모든 체인을 사람이 읽기 쉬운 형식으로 MATLAB 콘솔에 출력합니다. 디버깅에 유용합니다.

```matlab
oldImagingMode = Screen('HookFunction', proxyPtr, 'ImagingMode' [, imagingMode]);
```

제공된 프록시 창(proxy window) `'proxyPtr'`의 `imagingMode` 플래그를 `'imagingMode'`로 변경하거나 조회합니다. 프록시 창은 주로 `Screen('TransformTexture')`에서 영상 처리 연산을 정의하는 데 사용됩니다. 이전 `imagingMode`를 반환합니다.

```matlab
[leftglHandle, rightglHandle, glTextureTarget, format, multiSample, width, height] = Screen('HookFunction', windowPtr, 'SetDisplayBufferTextures' [, hookname][, leftglHandle][, rightglHandle][, glTextureTarget][, format][, multiSample][, width][, height][, deleteOldTexturesIfPossible=0]);
```

이미징 파이프라인의 최종 출력 색상 버퍼에 대한 외부 백킹 텍스처(backing texture)와 그 매개변수를 변경합니다. 선택적으로 이전에 사용하던 백킹 텍스처와 기존 매개변수를 반환합니다. 모든 새 매개변수는 선택 사항이며, 제공하지 않은 매개변수는 기존 값이 그대로 유지됩니다. `'deleteOldTexturesIfPossible'`가 `1`로 설정된 경우 `leftglHandle`과 `rightglHandle` 값이 반환되는 시점에 기존 백킹 텍스처가 이미 존재하지 않을 수 있으며, 버퍼 공유 해제(unsharing) 이후 값이 오래된(stale) 상태가 될 수도 있으므로 일부 사용 시나리오에서는 반환된 핸들이 쓸모없을 수 있다는 점에 유의하십시오.

이 기능은 `imagingMode` 플래그 `kPsychNeedFinalizedFBOSinks`와 `kPsychUseExternalSinkTextures`가 설정된 경우에만 동작하며, 그렇지 않으면 외부 변경이 거부됩니다. 기반 프레임버퍼를 불완전 상태(framebuffer incomplete)로 만드는 설정은 허용되지 않습니다. 그렇게 시도하면 실패하며 이전 프레임버퍼 설정으로 되돌리려 시도합니다. 멀티샘플 백킹 텍스처와 단일 샘플 텍스처 간에 전환하는 것은 자극 이미지 후처리에서 다양한 처리 오류를 유발하므로 허용되지 않습니다. `kPsychSinkIsMSAACapable` `imagingMode` 플래그를 설정하면 외부 싱크가 멀티샘플 백킹 텍스처를 제공할 수 있으며 그러한 텍스처를 원한다는 신호가 되고, 그렇지 않으면 외부 단일 샘플 텍스처만 요구됩니다. 구현체는 전체 이미징 파이프라인 구성에 따라 멀티샘플 텍스처 요청을 수용할지 결정합니다. 렌더링에는 MSAA를 허용하되 `multiSample` 리졸브(resolve) 단계를 내부적으로 수행하기로 결정할 수도 있습니다. 어느 경우든 창의 최종 `imagingMode`에 `kPsychSinkIsMSAACapable`이 존재하는지 여부가 이 함수 호출자가 멀티샘플 텍스처(`GL_TEXTURE_2D_MULTISAMPLE`)를 제공해야 하는지, 아니면 단일 샘플 비-2의 거듭제곱 텍스처(`GL_TEXTURE_2D`)를 제공해야 하는지를 알려 줍니다. 현재 구현은 `multiSample` 설정, 즉 백킹 텍스처의 픽셀당 유효 샘플 수 변경을 허용하지 않습니다. 이 제약은 가능하고 합리적인 경우 향후 소프트웨어 버전에서 완화될 수 있습니다.

매개변수와 그 의미는 다음과 같습니다.

- `'hookname'`: 현재 무시되며, 향후 확장을 위한 자리 표시자입니다.
- `'leftglHandle'`: `stereoMode 12`에서는 왼쪽 눈 텍스처의 OpenGL 텍스처 객체 핸들이며, 모노 모드에서는 모노 텍스처의 핸들입니다.
- `'rightglHandle'`: `stereoMode 12`에서는 오른쪽 눈 텍스처의 OpenGL 텍스처 객체 핸들이며, 모노 모드에서는 무시됩니다.
- `'glTextureTarget'`: 멀티샘플 구성에 따라 `GL_TEXTURE_2D` 또는 `GL_TEXTURE_2D_MULTISAMPLE`인 OpenGL 텍스처 타깃입니다.
- `'format'`: OpenGL 내부 텍스처 형식(예: `GL_RGBA`)입니다. 프레임버퍼 불완전 상태를 방지하려면 프레임버퍼 렌더링 가능한 형식이어야 합니다.
- `'multiSample'`: 텍셀(texel)당 샘플 수입니다. 단일 샘플 `GL_TEXTURE_2D` 텍스처는 `0`, `GL_TEXTURE_2D_MULTISAMPLE` 텍스처는 `0`보다 커야 합니다.
- `'width'` 및 `'height'`: 출력 프레임버퍼(=텍스처)의 너비와 높이(픽셀 또는 텍셀 단위)입니다.
- `'deleteOldTexturesIfPossible'`: 기본값은 `0`입니다. `1`로 설정하면 새 텍스처를 할당한 뒤 안전하게 삭제할 수 있는 경우 이전에 연결되어 있던 텍스처를 삭제하여 메모리를 절약합니다.

```matlab
[leftglHandle, rightglHandle, glTextureTarget, format, multiSample, width, height, leftFboId, rightFboId] = Screen('HookFunction', windowPtr, 'GetDisplayBufferTextures');
```

이미징 파이프라인의 최종 출력 색상 버퍼에 대한 백킹 텍스처의 OpenGL 핸들과 그 매개변수를 가져옵니다. `'leftFboId'`와 `'rightFboId'`는 `'leftglHandle'` 및 `'rightglHandle'` 출력 텍스처를 포함하는 관련 OpenGL 프레임버퍼 객체(FBO)의 ID를 반환합니다. 나머지 반환값의 의미는 위 `'SetDisplayBufferTextures'` 설명을 참고하십시오. 이 기능은 이미징 파이프라인이 활성화된 경우에만 동작합니다. 이 조회 함수는 내부적으로 생성·유지되는 백킹 텍스처와 외부에서 주입·유지되는 텍스처 모두에 대해 동작합니다. 내부적으로 생성된 텍스처(`kPsychUseExternalSinkTextures` 플래그가 없는 경우)에 대해서는 핸들을 읽기 전용으로 간주해야 합니다. 샘플링/읽기를 위해 텍스처를 바인딩하는 것은 적절하지만, 어떤 방식으로든 수정하는 것은 금지됩니다.

```matlab
Screen('HookFunction', windowPtr, 'ImportDisplayBufferInteropMemory' [, hookname][, viewId=0][, interopMemObjectHandle][, allocationSize][, formatSpec][, tilingMode][, memoryOffset][, width][, height][, interopSemaphoreHandle]);
```

주의(CAUTION): 실험적이고 불안정한 API입니다 — 예고 없이 하위 호환성이 깨지는 변경이 발생할 수 있습니다!

이미징 파이프라인의 최종 출력 색상 버퍼에 대한 현재 이미지 백킹 메모리를 외부에서 가져온(imported) 메모리로 교체합니다. 이 기능은 `imagingMode` 플래그 `kPsychNeedFinalizedFBOSinks`가 설정되어 있거나, 해당 플래그를 암묵적으로 설정하는 `stereoMode 12`가 활성화된 경우에만 동작합니다. 이는 OpenGL 외부 메모리 객체 확장(external memory objects extension)을 사용하여 예컨대 Vulkan GPU 및 드라이버로부터 외부 백킹 메모리를 가져와 파이프라인의 최종 출력 색상 버퍼 구현에 사용되는 텍스처의 새 백킹 메모리 객체로 할당합니다. 즉, Vulkan 장치 인스턴스 같은 외부 에이전트의 이미지 버퍼에 직접 렌더링할 수 있게 해 줍니다.

매개변수와 그 의미는 다음과 같습니다.

- `'hookname'`: 현재 무시되며, 향후 확장을 위한 자리 표시자입니다.
- `'viewId'`: `0`이면 왼쪽 눈/모노 프레임버퍼를 선택하고, `stereoMode 12` 구성에서 `1`이면 오른쪽 눈 프레임버퍼를 선택합니다.
- `'interopMemObjectHandle'`: 상호운용 이미지 백킹 메모리에 대한 운영체제별 핸들입니다.
- `'allocationSize'`: 가져올 `'interopMemObjectHandle'` 백킹 메모리의 바이트 크기입니다.
- `'formatSpec'`: 생성할 텍스처 유형입니다. `0` = `GL_RGBA8`, `1` = `GL_RGB10A2`, `2` = `GL_RGBA16F`, `3` = `GL_RGBA16`.
- `'tilingMode'`: 렌더링에 사용/가정할 타일링(tiling) 유형입니다. `0` = 선형(Linear, 비타일링), `1` = 타일링(Tiled).
- `'memoryOffset'`: 가져온 메모리 객체 내에서 사용할 메모리 오프셋(바이트 단위)입니다.
- `'width'`: 텍스처의 너비(픽셀 단위)입니다.
- `'height'`: 텍스처의 높이(픽셀 단위)입니다.
- `'interopSemaphoreHandle'`: 외부 상호운용 이미지 렌더링 완료 세마포어(semaphore)에 대한 운영체제별 핸들입니다. 이 핸들이 제공되면 `Screen()`은 가져온 상호운용 이미지로의 OpenGL 렌더링이 완료될 때마다 연관된 OpenGL 세마포어에 신호(signal)를 보냅니다.

```matlab
Screen('HookFunction', windowPtr, 'SetOneshotFlipFlags' [, hookname], flipFlags);
```

다음 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')` 실행 시 한 번만 적용할 특수 플래그를 지정합니다. `'hookname'`은 인자로 받지만 현재 무시됩니다. 당분간 `''` 또는 `[]`를 전달하십시오. 이 `'flipFlags'`는 다음 창 플립 연산 중에 적용되며, `"OneShot"` 자동 초기화를 막기 위해 `kPsychDontAutoResetOneshotFlags`를 함께 전달하지 않는 한 적용된 각 플래그는 적용 후 자동으로 초기화됩니다. 이 기능은 주로 프리플립(preflip) 연산이나 활성 제시 시퀀스 도중 이미징 파이프라인 처리 체인 내부에서 호출되어 해당 시퀀스의 동작을 수정하기 위한 것입니다. 현재 구현된 `'flipFlags'`는 다음과 같습니다: `kPsychSkipVsyncForFlipOnce`, `kPsychSkipTimestampingForFlipOnce`, `kPsychSkipSwapForFlipOnce`, `kPsychSkipWaitForFlipOnce`, `kPsychDontAutoResetOneshotFlags`.

```matlab
Screen('HookFunction', windowPtr, 'SetOneshotFlipResults' [, hookname], VBLTimestamp [, StimulusOnsetTime=VBLTimestamp][, Missed=0][, Beampos=-1]);
```

`Screen('Flip')` 또는 `Screen('AsyncFlipBegin')`에서 반환할 재정의(override) 타임스탬프 값을 지정합니다. `'hookname'`은 인자로 받지만 현재 무시됩니다. 당분간 `''` 또는 `[]`를 전달하십시오. 제공된 타임스탬프는 다음 창 플립 연산이 반환될 때 적용되어 대응하는 `Screen('Flip')` 반환값으로 돌려줍니다. 내부 타임스탬핑을 억제하려면 사전에 최소한 `kPsychSkipTimestampingForFlipOnce` 플래그를 지정하여 `'SetOneshotFlipFlags'` `HookFunction`을 호출해 두어야 합니다. 이 기능은 주로 이미징 파이프라인 처리 체인, 특히 `'PreSwapbuffersOperations'` 훅 체인 내부에서 호출되어 외부 디스플레이 클라이언트나 외부 타임스탬핑 메커니즘이 제공하는 자극 제시 타임스탬프를 주입하기 위한 것입니다. 주입할 수 있는 값은 다음과 같습니다.

- `'VBLTimestamp'`: `Flip` 완료의 VBL 타임스탬프, 또는 `Flip` 스케줄링에 유용한 의미상 동등한 값입니다.
- `'StimulusOnsetTime'`: 선택적 실제 자극 제시 시각입니다. 생략하면 `VBLTimestamp`로 설정됩니다. 반드시 `StimulusOnsetTime >= VBLTimestamp`여야 합니다.
- `'Missed'`: 제시 마감 시한 초과 추정치, 즉 `Screen('Flip')`의 `'Missed'` 플래그입니다. 생략 시 기본값은 `0`입니다.
- `'Beampos'`: `Flip`의 `'Beampos'` 반환 인자로 반환되는 플립 완료 시점의 빔 위치입니다. 생략 시 기본값은 `-1`입니다.

```matlab
Screen('HookFunction', windowPtr, 'SetWindowBackendOverrides' [, hookname][, pixelSize][, refreshInterval][, proj]);
```

윈도잉 시스템 대신 백엔드 클라이언트가 제공하는 다양한 창 속성의 재정의(override) 값을 지정합니다. `'hookname'`은 인자로 받지만 현재 무시됩니다. 당분간 `''` 또는 `[]`를 전달하십시오.

- `'pixelSize'`: `Screen('PixelSize', windowPtr)`가 반환하는 디스플레이의 순 색 깊이(net color depth)입니다.
- `'refreshInterval'`: 디스플레이 백엔드가 보고하는 초 단위 비디오 주사 간격으로, 적절히 변환되어 `Screen('NominalFramerate', windowPtr)`, `Screen('Framerate', windowPtr)`, 그리고 `Screen('GetFlipInterval', windowPtr)`에서 반환됩니다.
- `'proj'`: 2D 그리기용 투영 행렬(projection matrix) 재정의 값입니다. `proj = []`는 변경하지 않음, `proj = 1`은 재정의 비활성화, `proj = 4x4` 행렬은 모노 모드 그리기용, `proj = 4x4x2` 행렬은 스테레오 모드에서 왼쪽 눈 `(:,:,1)`과 오른쪽 눈 `(:,:,2)`에 별도 행렬을 적용합니다.

```matlab
[maxSDRToHDRScaleFactor, normalizedToHDRScaleFactor] = Screen('HookFunction', windowPtr, 'SetHDRScalingFactors' [, hookname][, maxSDRToHDRScaleFactor][, normalizedToHDRScaleFactor]);
```

SDR 색상 값 또는 HDR 색상 값을 창의 선형 HDR 색상 범위 및 단위로 매핑하기 위한 스케일링 계수를 조회하거나 지정합니다.

`'maxSDRToHDRScaleFactor'`는 SDR 콘텐츠의 최대 입력 색상 값이 어떤 색상 값으로 매핑되는지를 정의합니다. 이 값은 `Screen('MakeTexture')`가 SDR `uint8` 이미지 행렬의 색상/휘도 채널을 HDR 프레임버퍼와 호환되는 텍스처 값 범위로 변환할 때 사용됩니다. 또한 SDR 동영상 비디오 콘텐츠를 HDR 프레임버퍼로 매핑할 때도 사용됩니다. 예: 계수가 `80`이면 `MakeTexture`의 최대 `uint8` 텍스처 값 `255`나 SDR 동영상 비디오 프레임의 최대 성분 값이 출력 값 `80` 단위로 매핑됩니다. 이는 프레임버퍼가 니트(Nits) 단위로 동작할 때 전형적인 설정으로, 최대 SDR 콘텐츠 강도가 SDR 콘텐츠의 표준 최대치인 80 Nits에 매핑되도록 합니다.

`'normalizedToHDRScaleFactor'`는 HDR 콘텐츠의 가능한 최대 입력 색상 값이 어떤 색상 값으로 매핑되는지를 정의합니다. 이 값은 동영상 재생 시 HDR 동영상의 정규화된 선형 강도 범위 `0.0` - `1.0`을 선형 범위 `0.0` - 최대 HDR 강도로 매핑하는 데 사용됩니다. 프레임버퍼가 니트(Nits) 단위를 사용하는 경우, 정규화된 최댓값 `1.0`을 현재 HDR 디스플레이 표준(HDR10, HDR10+, DolbyVision 등)의 최대 강도인 10,000 nits로 매핑하기 위해 전형적으로 `10000`을 사용합니다. 프레임버퍼가 또 다른 일반 표준인 80 Nits의 배수 단위로 동작하도록 설정된 경우에는 값 `125`가 10,000 Nits에 해당하므로 계수 `125`가 전형적입니다. 이 스케일링 계수는 HDR 동영상 프레임을 SDR 창에 표시할 때도 사용되며, 이 경우에는 적절한 톤 매핑(tone-mapping) 연산자를 적용하지 않더라도 어느 정도 합리적인 화면이 표시되도록 일종의 단순 톤 매핑 연산자 역할로 HDR 값의 하위 일부 범위를 SDR 창의 `0.0` - `1.0` 강도 범위로 업스케일링합니다. 예를 들어 시작 기본값은 `0` - `500` nits 입력을 `0` - `1` 범위로 매핑합니다.

```matlab
colorGamut = Screen('HookFunction', windowPtr, 'WindowColorGamut' [, hookname][, colorGamut]);
```

온스크린 창 `'windowPtr'`의 현재 색역(color gamut) 설정을 반환하며, 선택적으로 새 설정을 지정합니다. `'hookname'`은 인자로 받지만 현재 무시됩니다. 당분간 `''` 또는 `[]`를 전달하십시오. 반환 인자 `'colorGamut'`은 현재 창에 할당된 색역을 지정하는 `2x4` 행렬입니다. 새 색역을 설정하기 위해 선택적 `'colorGamut'` 행렬 매개변수를 지정할 수 있습니다.

기본적으로 `'colorGamut'`은 모든 원소가 `0`인 행렬이며, 이는 색역이 할당되지 않았음을 의미하고 `Screen()`이 색역 의존적 처리를 수행할 때 (상황에 따라 달라질 수 있는) 합리적인 기본값을 사용하도록 합니다. 행렬을 직접 설정하는 경우 반드시 `2x4` 행렬이어야 하며, 1·2·3열에 각각 빨강(red), 초록(green), 파랑(blue) 원색의 CIE-1931 2D 색도 좌표(chromaticity coordinates)를, 4열에 백색점(white-point) 위치를 인코딩해야 합니다. 이는 온스크린 창의 시각 콘텐츠가 속해야 할 색 공간과 색역을 정의합니다. 현재 이 색역은 `pixelFormat 11`을 사용하는 동영상 재생(예: HDR 재생)에서만 사용됩니다. 동영상에서 비디오 프레임을 디코딩하여 반환할 때 `Screen()`은 이미지 픽셀을 동영상의 원본 색역에서 창에 지정된 색역으로 다시 매핑하는 색 공간 변환을 수행합니다. 동영상 재생을 시작하기 전에 `'WindowColorGamut'`을 호출하지 않은 경우, HDR 창에는 `BT-2020`, 표준 다이내믹 레인지(SDR) 창에는 `BT-709` 색역이 선택됩니다.

### 일반 참고 사항 (General notes)

- 훅 체인은 온스크린 창별로 관리되므로, 각 창은 서로 다른 구성과 활성화 상태를 가질 수 있습니다.
- 이 함수를 사용하기 전에 `'help PsychGLImageprocessing'`, `PsychDocumentation` 폴더, 그리고 Wiki에 있는 Psychtoolbox 이미징 파이프라인 관련 문서를 모두 읽어 보십시오. 추측만으로 사용하기에는 너무 복잡합니다 ;)

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
