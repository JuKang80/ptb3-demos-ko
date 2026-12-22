# Screen('DrawText')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-DrawText
- **확인 날짜**: 2026-12-22
- **번역 범위**: 공식 `Screen('DrawText')` 문서 전체 요약·재구성 (인코딩·유니코드 입력 방식, 위치·색상·배경색·기준선·텍스트 방향 인자, 반환값, 텍스트 렌더러 `Type 0`/`Type 1` 비교, 레이아웃 대안). 단, `yPositionIsBaseline`·`swapTextDirection`의 명시적 기본 숫자값, `newX`/`newY`/`textHeight` 단위, 최신 PTB 버전의 렌더러 변경 사항은 원문 미기재(`미확인`).

## 개요

`Screen('DrawText')`는 지정한 창 `windowPtr`에 문자열 `text`(중국어 등 유니코드 문자 포함 가능)를 그립니다. 줄바꿈·가운데 정렬 같은 텍스트 레이아웃 기능은 제공하지 않으므로, 기본 레이아웃이 필요하면 상위 함수인 **`DrawFormattedText()`**를 사용합니다.

```matlab
[newX,newY,textHeight]=Screen('DrawText', windowPtr, text [,x] [,y] [,color] [,backgroundColor] [,yPositionIsBaseline] [,swapTextDirection]);
```

- **[역주]** 원문 마지막 문단에 `"e.g, centered text output"`으로 마침표가 하나 빠진 오타(`e.g.,`)가 있습니다.

## 문자열 인코딩 및 유니코드 입력 방식

- **일반 문자열 (`char`)**: 원문 그대로 표준 MATLAB/Octave `char()acter` 문자열은 `Screen`의 현재 문자 인코딩 설정에 따라 해석됩니다. 기본값은 사용자 계정 언어 설정에 따른 `"system default locale"`입니다.
  - **[역주]** 원문에 `"char()acter"`로 함수명 `char()`와 영단어 `character`를 합쳐 쓴 비표준 표기가 있습니다.
  - 인코딩은 언제든 `Screen('Preference', 'TextEncodingLocale', newencoding)`으로 변경할 수 있습니다(예: UTF-8 멀티바이트 인코딩은 `Screen('Preference','TextEncodingLocale','UTF-8')`).
- **비-ASCII 문자열 보호 (`uint8`)**: MATLAB이나 Octave가 비-ASCII 문자열을 임의로 변환하지 못하게 하려면 `uint8()` 자료형으로 변환해 전달합니다.
- **유니코드 직접 전달 (`double`)**: `mytext = double(myunicodetext);`처럼 문자열을 `double` 행렬로 변환해 넘기면, `Screen`이 모든 `double` 숫자를 **유니코드 코드 포인트(Unicode code points)**로 직접 해석합니다.
- **유니코드 지원 조건**: 기본 고품질 텍스트 렌더러를 선택하면 모든 운영체제에서 유니코드 그리기를 지원합니다. 단, 실제로 출력하려면 해당 유니코드 문자 집합을 포함한 **글꼴(font)**을 선택해야 합니다.

## 선택 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `x`, `y` | 직전 텍스트 그리기 후 펜 위치 (초기 시작 시 `(0, 0)`) | 텍스트 펜(pen) 시작 위치 |
| `color` | 초기 시작 시 **검정(black)** | CLUT 인덱스(스칼라), `[r g b]` 3원소, 또는 `[r g b a]` 4원소 색상 |
| `backgroundColor` | 투명 (배경 채우지 않음) | 텍스트 뒤 배경 영역 색상 (아래 주의사항 참고) |
| `yPositionIsBaseline` | 비활성(`off`) | 전역 텍스트 위치 환경설정을 덮어씀. `1`이면 `y`가 텍스트 **기준선(baseline)**, 그 외에는 텍스트 **상단(top)**을 의미 |
| `swapTextDirection` | 좌→우 (기본) | `1`로 지정하면 히브리어 등 우→좌(right-to-left) 문자에 맞게 텍스트 방향을 반전 |

- **`backgroundColor` 주의사항**:
  - 기본적으로 텍스트는 창에 이미 그려진 영상 위에 투명하게 그려집니다.
  - 텍스트 배경 그리기를 사용하려면 `backgroundColor`를 명시하고, 경우에 따라 `Screen('Preference', 'TextAlphaBlending', 1)` 및 원문 그대로 `Screen('Blendfunction', ...)`으로 사용자 정의 알파 블렌딩을 활성화해야 합니다.
  - 원문 그대로 배경과 텍스트의 표시 결과는 운영체제와 텍스트 렌더러에 따라 달라지거나(`accross`) 아예 지원되지 않을 수 있으므로, **신뢰하고 의존할 기능이 아닙니다**.
  - **[역주]** 원문에 `"Blendfunction"`(표준 대소문자는 `BlendFunction`)과 `"accross"`(`across`의 오타)가 있습니다.
- **`yPositionIsBaseline` 이력**:
  - 원문 그대로 구버전 PTB(`Old PTB's`)는 `1`(기준선 기준)과 동일한 동작을 했으나, 초기 Psychtoolbox-3 버전에서 이 동작이 재현되지 않아 현재는 새 동작(상단 기준)을 기본값으로 유지하고 있습니다.
  - **[역주]** 원문에 `"Old PTB's"`(복수형 `PTBs`에 아포스트로피 오용)가 있습니다.
- **`swapTextDirection` 예시**:
  - 원문 그대로 히브리어(`hebrew`) 같은 우→좌 표기 스크립트 처리에 사용합니다.
  - **[역주]** 원문에 고유명사 `"hebrew"`가 소문자로 표기되어 있습니다(`Hebrew`).

## 반환값

- **`newX`, `newY`**: 텍스트를 그린 뒤의 최종 펜 위치를 선택적으로 반환합니다.
- **`textHeight`**: 원문 그대로 현재 문자열의 높이를 선택적으로 반환하며(`"optionally return height"`), 현재 텍스트 렌더러가 지원하지 않으면 **`0`**을 반환할 수 있습니다.
  - **[역주]** 원문 `"textHeight" optionally return height`에서 단수 주어에 `returns` 대신 `return`이 쓰였습니다.

## 텍스트 렌더러 선택 (`Screen('Preference', 'TextRenderer', Type)`)

`Screen('Preference', ...)`를 통해 알파 블렌딩·안티앨리어싱 설정 외에도 텍스트 렌더링 엔진을 선택할 수 있습니다.

| `Type` | 구분 | OS별 구현 및 특징 |
|---|---|---|
| `0` | 레거시 OS 전용 렌더러 | • **Linux**: 빠르지만 저품질인 OpenGL display list 렌더러 (유니코드·안티앨리어싱 미지원)<br>• **MS-Windows**: GDI 기반 렌더러<br>• **OS X (macOS)**: 원문 그대로 `Apples CoreText` 렌더러 (느리지만 안티앨리어싱·유니코드 등 지원)<br>일반적으로는 사용하지 않는 것이 좋으며, 구형 실험 스크립트 호환용으로만 제공되고 향후 제거될 수 있음 |
| `1` (**기본값**) | 고품질 렌더러 | 외부 플러그인으로 로드되는 **FTGL** 기반 OpenGL 고속·고품질 렌더러. 유니코드, 안티앨리어싱 등 다양한 기능 지원 |

- **[역주]** 원문에 `"Apples CoreText"`로 소유격 아포스트로피가 빠져 있습니다(`Apple's CoreText`, 현 macOS).

## 원문 미확인 사항

- `yPositionIsBaseline`·`swapTextDirection`의 명시적 기본 숫자값(`0` 여부) 및 `yPositionIsBaseline`에 대응하는 전역 `Screen('Preference', ...)` 키 이름: `미확인`
- `newX`, `newY`, `textHeight`의 명시적 좌표 단위 및 문자열 내 줄바꿈 문자(`\n`) 처리 방식: `미확인`
- 최신 Psychtoolbox 버전에서의 추가 `TextRenderer` 타입 번호 또는 macOS/Windows 기본 렌더러 변경 여부: `미확인`

## 관련 함수

- `TextBounds`, `TextSize`, `TextFont`, `TextStyle`, `TextColor`, `TextBackgroundColor`, `Preference`
