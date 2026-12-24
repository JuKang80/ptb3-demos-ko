# Screen('Resolution')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-Resolution
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('Resolution')` 문서 전체 요약·재구성 (화면 해상도·주사율·색 깊이 조회 및 변경, `newPixelSize` 제약, MS-Windows 및 Linux/X11 다중 디스플레이 동작, 자동 복구 조건과 예외, `specialMode` 주의사항). 단, 반환 구조체 필드명, 일부 인자 생략(`[]`) 시 유지 동작, `specialMode` 세부 기능, Wayland 및 최신 macOS 동작은 원문 미기재(`미확인`).

## 개요

`Screen('Resolution')`은 지정한 화면 `screenNumber`의 디스플레이 설정(해상도, **주사율(refresh rate)**, 픽셀 깊이)을 조회하거나 변경합니다.

```matlab
oldResolution=Screen('Resolution', screenNumber [, newwidth][, newheight][, newHz][, newPixelSize][, specialMode]);
```

- 현재 설정을 담은 구조체를 반환하며, 선택 인자를 지정하면 새 해상도(`newwidth` × `newheight`), **주사율(refresh rate)**(`newHz`), 프레임버퍼 픽셀 깊이(`newPixelSize`)를 적용합니다.
  - 원문 그대로: `Returns a struct "oldResolutions" with the current settings`
  - **[역주]** 함수 시그니처에서는 반환 변수명이 단수 `oldResolution`이지만, 본문 설명에서는 복수형 `"oldResolutions"`로 불일치하게 표기되어 있습니다.
- 유효하지 않거나 호환되지 않는 설정을 전달하면 오류가 발생합니다. 지원되는 설정 조합 목록은 `Screen('Resolutions')`로 조회할 수 있습니다.

## 인자 및 기본값

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| `screenNumber` | (필수) | 디스플레이 설정을 조회·변경할 대상 화면 번호 |
| `newwidth`, `newheight` | 생략 시 조회(또는 미변경) | 새로 설정할 화면 가로·세로 해상도 |
| `newHz` | 생략 시 조회(또는 미변경) | 새로 설정할 **주사율(refresh rate)** |
| `newPixelSize` | `32 bpp` 또는 `24 bpp` (시스템 기본값, 건드리지 않는 것을 권장) | 새로 설정할 프레임버퍼 픽셀 깊이(색 깊이) |
| `specialMode` | 건드리지 말 것 | 정확히 용도를 알지 못하면 절대 변경하지 말아야 하는 내부용 플래그(원문에서 용도 비공개) |
| `oldResolution` | — | 변경 전(또는 현재) 해상도·**주사율(refresh rate)**·픽셀 깊이를 담은 구조체 |

## `newPixelSize` (색 깊이) 주의사항

- `newPixelSize`는 기본값인 **`32 bpp`** 또는 **`24 bpp`** 이외의 값으로 변경하지 말고 그대로 두는 것이 가장 좋습니다.
  - 원문 그대로: `iow. it should be best left alone.`
  - **[역주]** 원문에 `"in other words"`의 비표준 약어 `"iow."`가 쓰였습니다.
- **`16 bpp`**: 알파 블렌딩이 비활성화되며, 색상 해상도가 채널당 **5비트(5 bits)**로 급격히 저하됩니다. 다른 비표준 설정도 일부 시스템에서 알파 블렌딩을 손상시킬 수 있습니다.
- **`8 bpp`**: 원문 그대로 `MacOS/X`에서는 전혀 지원되지 않으며, 다른 모든 운영체제에서도 화면 아티팩트(artifacts)가 발생합니다.
  - **[역주]** 원문에 구 macOS 명칭이 비표준 표기인 `"MacOS/X"`로 적혀 있습니다(당시 표준 표기는 `Mac OS X`, 현 `macOS`).
- **CLUT 애니메이션**: CLUT 애니메이션을 사용할 때도 반드시 **`32 bpp`**를 사용해야 합니다.

## 운영체제별 동작 및 제약

### MS-Windows

- 모든 MS-Windows 환경에서 동작이 보장되지 않으며, 시스템 구성에 따라 결과가 다를 수 있습니다(`your mileage may vary...`).

### Linux / X11 (클래식 X-Server)

- **단일 디스플레이 / X-Screen당 단일 디스플레이**: 일반적인 의미의 디스플레이 설정 전환은 단일 디스플레이 구성이나, X-Screen 하나당 디스플레이가 하나씩 연결된 다중 X-Screen 구성에서만 정상적으로 작동합니다. `Screen('Resolution')`은 이러한 구성(즉, `Screen('Screens')`가 나열하는 X-Screen당 단일 디스플레이 구성)에서 사용하는 것이 권장됩니다.
  - 원문 그대로: `(as listed by Screen('Screens').`
  - **[역주]** 원문에서 여는 괄호 `(`에 대응하는 닫는 괄호 `)`가 누락되었습니다(정확한 표기는 `(as listed by Screen('Screens')).`).
- **X-Screen당 다중 디스플레이 구성**: 이 환경에서는 `Screen('Resolution')`이 전체 프레임버퍼 크기(`newwidth`, `newheight`)만 변경하며 나머지 인자는 조용히 무시됩니다.
  - 원문 그대로: `ie., 'newwidth' and 'newheight'`
  - **[역주]** 원문에 `"i.e.,"`의 첫 번째 마침표가 빠진 `"ie.,"`가 쓰였습니다.
  - 연결된 디스플레이가 실제로 표시할 수 있는 것보다 더 큰 X-Screen과 전체 화면 **온스크린 창**을 만들 수 있어 특수 기법에는 활용할 수 있으나 혼란을 초래하기 쉽습니다.
  - X-Screen 하나에 여러 디스플레이가 연결된 Linux/X11 환경에서는 개별 디스플레이의 해상도, 비디오 **주사율(refresh rate)**, 패닝(panning), 상대 위치, 미러 모드(`"mirror modes"`), 좌우 배치(`"side by side"`), 상하 배치(`"on top of each other"`) 등을 제어할 수 있는 **`Screen('ConfigureDisplay')`** 사용을 권장합니다.

## 디스플레이 설정 자동 복구 및 예외

- **자동 복구 조건**: 스크립트가 모든 창을 닫고 정상 종료되거나 오류가 발생해 종료되면, Psychtoolbox가 디스플레이 제어판에 설정된 시스템 기본 해상도로 자동 복구합니다. MATLAB을 `quit` 명령으로 종료할 때도 시스템 설정이 복구됩니다.
  - 원문 그대로: `restore the systems display resolution`
  - **[역주]** 원문에 `"systems"`의 소유격 아포스트로피가 빠져 있습니다(정확한 표기는 `"the system's display resolution"`).
- **자동 복구가 되지 않는 예외**:
  1. **다중 디스플레이 Linux 환경**: 디스플레이 설정이 **절대 자동으로 복구되지 않습니다**.
  2. **온스크린 창을 열고 닫지 않은 경우**: `Screen('Resolution')`만 호출하고 **온스크린 창**을 열었다가 닫는 과정을 한 번도 거치지 않으면, Psychtoolbox가 디스플레이 설정을 자동으로 복구하지 않습니다.

## 원문 미확인 사항

- 반환 구조체 `oldResolution`의 정확한 필드명(예: `width`, `height`, `hz`, `pixelSize` 등)과 각 필드 자료형: `미확인`
- 일부 항목만 변경하기 위해 특정 선택 인자에 빈 행렬 `[]`을 전달했을 때 기존 값 유지 여부: `미확인`
- `specialMode` 인자의 허용 값과 구체적 기능(원문에서 의도적으로 미공개): `미확인`
- Linux Wayland 환경 및 최신 macOS(Apple Silicon / Retina)에서의 해상도 전환 및 자동 복구 동작: `미확인`

## 관련 함수

- `Screen('Resolutions')` (본문에 `Screen('Screens')`, `Screen('ConfigureDisplay')`도 함께 언급)
