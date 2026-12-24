# Screen('ColorRange')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-ColorRange
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('ColorRange')` 문서 전체 요약·재구성 (`maximumvalue` 범위 매핑과 `1.0` 특수 모드, `clampcolors` 기본 클램핑 및 `0`·`-1` 비클램핑·셰이더 우회 동작, 온스크린 창 호출 시점 주의, `uint8` 배열·텍스처 미재조정과 `MakeTexture`의 `floatprecision`·`applyToDoubleInputMakeTexture` 옵션). 단, `clampcolors` 초기 활성 상태의 숫자값, `applyToDoubleInputMakeTexture` 초기 기본값, `maximumvalue <= 0` 입력 처리, 셰이더·비클램핑 모두 미지원 환경 동작은 원문 미기재(`미확인`).

## 개요

`Screen('ColorRange')`는 지정한 창(`windowPtr`) 또는 그와 연결된 오프스크린 창(offscreen window)에 그릴 때 PTB가 허용하는 색상 성분 최대값(`maximumvalue`)과 클램핑(clamping) 동작, 그리고 `Screen('MakeTexture')`의 `double` 입력 처리 방식을 설정하거나 기존 설정값을 반환합니다.

```matlab
[oldmaximumvalue, oldclampcolors, oldapplyToDoubleInputMakeTexture] = Screen('ColorRange', windowPtr [, maximumvalue][, clampcolors][, applyToDoubleInputMakeTexture]);
```

## 인자 및 반환값

| 항목 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 색상 범위 설정을 조회하거나 변경할 대상 창 핸들 |
| `maximumvalue` | 비디오 하드웨어가 표시할 수 있는 최대 정수값 (예: 표준 `8`비트/채널 프레임버퍼에서 `255`) | 허용되는 색상 성분(R, G, B, alpha 또는 밝기)의 최대값. `0`은 최소 출력 강도, `maximumvalue`는 최대 출력 강도에 매핑됨 |
| `clampcolors` | 클램핑 활성화 (정확한 초기 숫자값은 `미확인`) | `0`: 하드웨어 지원(또는 **셰이더** 우회)을 통한 클램핑 해제, `-1`: PTB 자체 비클램핑 구현 강제 사용 |
| `applyToDoubleInputMakeTexture` | `미확인` | `1`: MATLAB `double` 행렬을 일반 **텍스처**로 만드는 `Screen('MakeTexture')` 호출에도 `maximumvalue` 범위 적용 |
| `oldmaximumvalue`, `oldclampcolors`, `oldapplyToDoubleInputMakeTexture` | — | 호출 직전까지 적용되어 있던 각 설정의 이전 값 |

## `maximumvalue` 동작 및 `1.0` 특수 모드

- **기본 범위 및 클램핑**: PTB는 제공된 색상 성분(red, green, blue, alpha 또는 intensity)이 `0`~`maximumvalue` 범위에 있다고 기대합니다. 클램핑이 켜져 있으면 범위 밖의 값은 `0` 또는 `maximumvalue`로 자동 포화(clamped)됩니다.
- **초기 기본값**: 처음에는 색상 범위 클램핑이 활성화되어 있으며, `maximumvalue`는 사용 중인 비디오 하드웨어가 표시할 수 있는 가장 큰 정수(예: 대부분의 일반 소비자용 그래픽 하드웨어의 표준 **`8`비트/색상 채널** 프레임버퍼에서는 **`255`**)로 설정됩니다.
- **`maximumvalue == 1.0` 특수 의미**: `maximumvalue`를 **`1.0`**으로 설정하면 OpenGL 네이티브 부동소수점 색상 범위인 **`0.0`~`1.0`**으로 색상 값을 직접 전달합니다. 이 설정에는 두 가지 장점이 있습니다.
  1. **디스플레이 색 깊이 독립성**: 더 높은 색 해상도의 하드웨어에서 실행할 때도 코드를 다시 작성할 필요가 없습니다.
  2. **성능 향상 가능성**: PTB가 색상 범위 재매핑(remapping) 연산을 생략할 수 있어 경우에 따라 그리기 속도가 크게 빨라집니다.

## `clampcolors` 동작 (`0`과 `-1`)

- **기본 동작**: OpenGL은 기본적으로 색상을 `0`~`maximumvalue` 범위로 클램핑합니다(음수 색상은 `0`으로, `maximumvalue` 초과 값은 `maximumvalue`로 고정).
- **`clampcolors = 0`**: 비클램핑 색상(unclamped colors)을 지원하는 하드웨어에서 색상 클램핑을 해제해, 음수를 포함한 임의의 부동소수점 숫자를 색상 값으로 전달할 수 있게 합니다.
  - 특수 HDR(high dynamic range) 디스플레이 장치나 PTB 이미지 처리 파이프라인(image processing pipeline)의 특정 영상 처리 연산과 함께 쓸 때 유용합니다.
  - 하드웨어/운영체제가 비클램핑 색상은 지원하지 않지만 **셰이더**(shaders)는 지원하는 경우, `Screen`은 **셰이더** 기반 우회 방식(shader-based workaround)으로 비클램핑 색상 처리를 활성화하려고 시도합니다(일부 성능 저하 동반).
  - **[역주]** 원문 `"This allows to pass arbitrary..."`는 영어 어법상 `"allows you to pass"` 또는 `"allows passing"`이 더 자연스럽습니다.
- **`clampcolors = -1`**: `Screen`이 항상 자체 비클램핑 색상 구현을 사용하도록 강제합니다. 일부 그래픽 하드웨어에서는 그려지는 객체의 색상 처리 정밀도를 높일 수 있지만, 마찬가지로 속도 저하가 발생할 수 있습니다.

## 호출 시점 및 텍스처 처리 주의사항

- **호출 시점 제약 (`CAUTION`)**: **온스크린 창**의 색상 범위나 클램핑 설정을 이 함수로 변경하면, 그 변경은 이 함수 호출 **이후에** 생성된 **텍스처**와 오프스크린 창에만 적용되며 이전에 이미 생성된 것에는 적용되지 않습니다. 따라서 코드 동작의 일관성을 위해 **온스크린 창**을 생성한 직후 바로 호출하는 것이 권장됩니다.
  - **[역주]** 원문에 영국식 철자 `"behaviour"`가 사용되었습니다.
- **`uint8` 배열 및 일반 텍스처 미재조정**: `uint8` 배열로 전달된 색상 값이나 비디오 캡처, 동영상, `Screen('MakeTexture')` 등에서 만들어진 **텍스처**는 이미 해당 색 깊이에 맞는 형식이라고 간주되므로 재조정(rescale)되지 않습니다(`"asthey are (expected) to be in a proper format for the given color depth already"`).
  - **[역주]** 원문에 `"as they"`의 띄어쓰기가 빠진 `"asthey"` 오타가 있습니다.
- **고정밀 부동소수점 텍스처**: 비클램핑 상태로 **`16 bpc`** 또는 **`32 bpc`** 부동소수점 색 정밀도의 이미지 행렬을 전달하려면 `Screen('MakeTexture')`의 선택 플래그 `floatprecision`을 사용합니다.
- **`applyToDoubleInputMakeTexture = 1`**: MATLAB `double`형 행렬로 전달되는 일반 **텍스처**에 `Screen('MakeTexture')`가 `maximumvalue` 설정을 적용하도록 강제할 수 있습니다.
  - `0`~`maximumvalue` 범위의 `double` 입력을 허용해 코드 일관성을 높여 주지만, 유효 값은 여전히 해당 범위로 제한되며 **`8`비트(`256`단계)** 정밀도로만 표현됩니다.
  - 따라서 이러한 `uint8` 저정밀도 **텍스처**에는 `clampcolors` 설정 설명이 적용되지 않습니다(`"ie., the description of the 'clampcolors' setting do not apply to such uint8 low-precision textures!"`).
  - 제약 없는 전체 정밀도 **텍스처**가 필요하다면 메모리와 연산 자원을 더 사용하더라도 `floatprecision` 플래그를 적절히 설정해야 합니다.
  - **[역주]** 원문에 `"ie.,"`(`"i.e.,"`의 마침표 누락 — 앞 문단에서는 `"i.e."`로 표기해 혼용됨), 단수 주어 `"the description"` 뒤에 복수 동사 `"do not apply"`가 온 수 일치 오류(올바른 표기: `"does not apply"`), 고유명사 `"Matlab"`(표준 표기: `MATLAB`)이 포함되어 있습니다.

## 원문 미확인 사항

- `clampcolors` 초기 활성화 상태의 정확한 숫자 반환값(예: `1` 여부; 원문은 활성화 사실과 `0`, `-1`만 명시): `미확인`
- `applyToDoubleInputMakeTexture`의 초기 기본값(예: `0` 여부; 원문은 `1` 설정 시 동작만 명시): `미확인`
- `maximumvalue`에 `0` 이하의 값이나 유효하지 않은 값을 전달했을 때의 처리 방식: `미확인`
- 하드웨어/OS가 비클램핑 색상과 **셰이더**를 모두 지원하지 않을 때 `clampcolors = 0` 또는 `-1` 설정 시의 동작: `미확인`

## 관련 함수

- `OpenWindow`
- `OpenOffscreenWindow`
