# Screen('OpenOffscreenWindow')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-OpenOffscreenWindow
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('OpenOffscreenWindow')` 문서 전체 요약·재구성 (오프스크린 창 개념 및 `MakeTexture` 대비 용도, 인자별 기본값·색상 깊이·이미징 파이프라인 부동소수점 정밀도, `specialFlags`, `multiSample` 안티앨리어싱 제약 및 `CopyWindow` 우회 절차, 닫기 주의사항). 단, `specialFlags` 플래그 간 비트마스크 조합 규칙, 반환값 `rect`의 명시적 원소 형식, 이미징 파이프라인 비활성화 시 `pixelSize`별 채널 구성 및 `color` 기본값(`white`)의 구체적 수치는 원문 미기재(`미확인`).

## 개요

`Screen('OpenOffscreenWindow')`는 오프스크린 창(offscreen window)을 엽니다. 오프스크린 창은 본질적으로 그리기(draw)가 가능한 창처럼 다룰 수 있는 OpenGL **텍스처**입니다.

```matlab
[windowPtr,rect]=Screen('OpenOffscreenWindow',windowPtrOrScreenNumber [,color] [,rect] [,pixelSize] [,specialFlags] [,multiSample]);
```

- **사용 용도**: 구 OS-9 Psychtoolbox용 기존 코드를 계속 동작시키거나, 빠르게 그린 뒤 나중에 **텍스처**로 활용할 오프스크린 그리기 캔버스가 필요할 때 사용합니다.
- **이미지 행렬 표시 시 대안**: 이미 만들어 둔 MATLAB 이미지 행렬을 빠르게 표시하려는 목적이라면 `Screen('MakeTexture')`를 대신 사용하는 편이 훨씬 높은 그리기 속도를 제공합니다. 원문 그대로 `"It allow for significantly higher drawing speeds."`라고 안내합니다.
  - **[역주]** 원문에 단수 주어 `It` 뒤에 `"allow"`가 쓰였으나 문법적으로는 `"allows"`가 맞습니다.

## 인자 및 동작

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| `windowPtrOrScreenNumber` | (필수) | 대상 화면(임의의 `windowPtr` 또는 `screenNumber >= 0`) 또는 화면 없음(`screenNumber = -1`). 실제 화면을 지정할 때는 호출 시점에 해당 화면에 이미 열린 `Screen` 창이 존재해야 함 |
| `color` | `white` | 각 픽셀의 초기 배경색으로 채울 CLUT 인덱스(스칼라, `[r g b]` 3원소, 또는 `[r g b a]` 4원소) |
| `rect` | `windowPtr` 지정 시 창 전체 / `screenNumber` 지정 시 화면 전체 / `-1`이면 주 화면 크기 | 오프스크린 창의 크기. 지정할 경우 최소 `1`픽셀 이상을 포함해야 함. 어떤 경우든 새로 열린 오프스크린 창은 좌측 상단이 원점인 자체 좌표계를 사용 |
| `pixelSize` | `screenNumber = -1`이면 `32` / 화면·창 지정 시 해당 대상의 깊이 | 픽셀당 비트 깊이. `0` 또는 `[]` 지정 시 `32`비트/픽셀로 대체 |
| `specialFlags` | `0` | 특수 속성 지정 플래그 (`1`, `2`, `8`, `32`) |
| `multiSample` | `0` | 안티앨리어싱 그리기에 사용할 픽셀당 표본 수 (`0`이면 미적용) |
| `windowPtr`, `rect` | — | 생성된 오프스크린 창 핸들 및 사각형 영역 반환값 |

- **[역주]** `rect` 설명 원문에 `'"rect" specifies the size of the offscreen window If supplied, "rect" must contain at least one pixel.'`로 `"offscreen window"` 뒤에 마침표(`.`)가 빠져 있습니다.
- **[역주]** `windowPtrOrScreenNumber` 설명 원문에 `"no screen(screenNumber=-1)"`으로 괄호 앞 공백이 빠져 있습니다.

## `pixelSize` 및 이미징 파이프라인 정밀도

- **기본 허용 깊이**: 화면을 지정하지 않은 경우(`screenNumber = -1`) 기본값은 `32`이며, `8`, `16`, `24`, `32`비트 중 유효한 깊이를 지정할 수 있습니다. `pixelSize`에 `0` 또는 `[]`를 전달하면 기본값 `32`비트/픽셀로 대체됩니다.
- **화면/창 지정 시 기본 깊이**: 원문 그대로 `"If you specify a screen number of windowPtr, then the default depth is that of the screen or window."`라고 설명합니다.
  - **[역주]** 원문에 `"a screen number of windowPtr"`로 쓰였으나 문맥상 `"or"`(`a screen number or windowPtr`)의 오타입니다.
- **이미징 파이프라인 활성화 시 (`imagingmode` 플래그 `> 0`)**:
  - 원문 그대로 `"(imagingmode flag > 0 in Screen('OpenWindow'),"` 조건으로 스크립트를 실행하면, 모든 오프스크린 창은 항상 4개 색상 채널(RGBA)을 가지며 추가로 **`64`비트**(채널당 `16`비트 부동소수점 정밀도) 또는 **`128`비트**(채널당 `32`비트 부동소수점 정밀도)를 선택할 수 있습니다.
  - **[역주]** 원문 `"(imagingmode flag > 0 in Screen('OpenWindow'),"`에서 여는 괄호 `(`에 대응하는 닫는 괄호 `)`가 누락되었습니다.
  - **`64`비트 폴백**: `64`비트를 선택했으나 하드웨어가 부동소수점 정밀도를 지원하지 않으면, 채널당 **`15`비트** 부호 있는 정수(signed integer) 형식을 대신 시도합니다.
  - **OpenGL-ES 하드웨어**: 채널당 `32`비트 부동소수점(`32 bpc float`) 또는 `8`비트 정수 형식만 지원하므로, `32`를 초과하는 `pixelSize`는 가능할 경우 자동으로 `128`비트/픽셀로 조용히 상향(upgrade)됩니다.

## `specialFlags` 옵션

- **`0` (기본값)**: 특수 속성 미적용.
- **`1`**: 가능하면 `GL_TEXTURE_2D` 형식으로 오프스크린 창을 생성합니다. 현재 `GL_TEXTURE_2D` 형식은 `specialFlags = 2` 설정과 자동으로 호환되지 않습니다.
- **`2`**: 오프스크린 창을 특히 높은 정밀도로 그립니다. 자세한 내용은 `Screen('DrawTexture')` 도움말의 `specialFlags = 2` 항목을 참조합니다.
- **`8`**: `GL_TEXTURE_2D` **텍스처**에 대한 자동 mipmap 생성을 방지합니다.
- **`32`**: `Screen('Close')` 호출 시 이 오프스크린 창이 자동으로 닫히지 않도록 방지합니다.

## `multiSample` 안티앨리어싱 및 제약사항

- 원문 그대로 생략 시 기본값은 `0`이며 안티앨리어싱을 수행하지 않습니다(`"defaults to zero if omitted, ie., no anti-aliasing is performed"`).
  - **[역주]** 원문에 `"ie.,"`(`i.e.,`의 마침표 누락)로 표기되어 있습니다.
- 양수(`> 0`)를 지정하고 시스템이 오프스크린 창 안티앨리어싱 그리기를 지원하며 이미징 파이프라인이 활성화되어 있으면, 요청한 표본 수 이상으로 할당을 시도하고 하드웨어가 감당하지 못하면 더 낮은 표본 수로 안전하게 폴백(gracefully fall back)합니다.
- 이미징 파이프라인이 비활성화되어 있으면 `multiSample` 인자는 경고 없이 무시됩니다.
- **직접 그리기/변환 불가 (하드웨어 제약)**: 안티앨리어싱된 오프스크린 창은 `Screen('TransformTexture')` 변환이나 `Screen('DrawTexture')` 그리기에 직접 사용할 수 없습니다.
- **표시용 변환 절차**:
  1. 동일한 크기(`rect`)와 색상 형식(`pixelSize`)을 가진 일반 오프스크린 창을 먼저 생성합니다.
  2. `Screen('CopyWindow', antialiasedWindowhandle, normalWindowhandle)`을 호출해 내용을 일반 오프스크린 창으로 복사합니다. 이 과정에서 실제 안티앨리어싱 변환과 표시 가능한 콘텐츠 생성이 이루어집니다.

## 창 닫기 주의사항 (NOTE)

- `Screen`이 연 창은 `Screen`만 인식하므로 반드시 `Screen('Close', w)` 등 `Screen` 명령으로 닫아야 합니다.
- MATLAB은 `Screen`의 창을 알지 못하므로 MATLAB의 `CLOSE` 명령으로는 `Screen` 창을 닫을 수 없습니다.

## 원문 미확인 사항

- `specialFlags` 값(`1`, `2`, `8`, `32`) 간 비트마스크 조합 가능 여부 및 그 외 값의 의미: `미확인`
- 반환값 `rect`의 명시적 원소 구성(`[0 0 width height]` 형태 여부): `미확인`
- `color` 기본값 `white`의 구체적 수치(`255` vs `1.0`) 및 이미징 파이프라인 비활성화 시 `8`/`16`/`24`/`32`비트별 채널 구성: `미확인`

## 관련 함수

- `OpenWindow`
