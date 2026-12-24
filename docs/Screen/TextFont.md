# Screen('TextFont')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-TextFont
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('TextFont')` 문서 전체 요약·재구성 (창의 텍스트 글꼴 조회·설정, 글꼴 이름·번호 지정 방식과 이식성, 최대 길이 및 기본 글꼴 설정, 미설치 글꼴 요청 시 렌더러별 동작, OSX 특수 글꼴과 `textStyle` 동시 지정, Linux/OSX FontConfig 지정자). 단, 운영체제별 초기 기본 글꼴 이름, Windows/Linux의 `oldFontNumber` 반환값, `textStyle` 플래그 수치 목록, `See also` 항목은 원문 미기재(`미확인`).

## 개요

`Screen('TextFont')`는 지정한 창 `windowPtr`에서 이후 텍스트를 그릴 때 사용할 글꼴(font)을 조회하거나 설정합니다.

```matlab
[oldFontName,oldFontNumber,oldTextStyle]=Screen('TextFont', windowPtr [,fontNameOrNumber][,textStyle]);
```

## 인자 및 반환값

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 글꼴을 조회하거나 설정할 대상 창 핸들 |
| `fontNameOrNumber` | 생략 시 조회 전용 | 설정할 글꼴 이름(문자열 또는 문자열 1개를 담은 셀 배열, 최대 255자) 또는 글꼴 번호 |
| `textStyle` | 생략 가능 | OSX의 일부 특수 글꼴 선택 시 글꼴 이름과 함께 지정하는 텍스트 스타일 |
| `oldFontName` | — | 이전(또는 현재) 글꼴 이름 |
| `oldFontNumber` | — | 이전(또는 현재) 글꼴 번호 |
| `oldTextStyle` | — | 이전(또는 현재) 텍스트 스타일 |

## 글꼴 지정 방식 및 기본 글꼴

- **글꼴 이름 vs 글꼴 번호**:
  - 글꼴은 이름(예: `'Helvetica'`) 또는 번호로 지정할 수 있습니다.
  - **글꼴 번호**는 Mac 기기마다 일관되지 않으며, MS-Windows와 Linux에서는 지원되지 않고 조용히 무시됩니다. 주로 구버전 OS-9 Psychtoolbox와의 하위 호환성을 위해 남아 있으므로, 신뢰성과 이식성을 위해 **글꼴 이름** 사용을 권장합니다.
- **글꼴 이름 형식**: 최대 **255자** 길이의 문자열(예: `'Helvetica'`) 또는 최대 255자 문자열 1개를 담은 리스트/셀 배열(예: `{'Helvetica'}`)로 전달할 수 있습니다.
- **기본 글꼴**: 기본 글꼴은 운영체제에 따라 다르며 가독성이 좋은 글꼴로 자동 선택됩니다. 기본 글꼴의 조회·변경은 `Screen('Preference', 'DefaultFontName')`으로 수행합니다.

## 미설치 글꼴 요청 및 FTGL 렌더러 동작

- 존재하지 않는 글꼴을 요청해도 오류가 나지 않고 아무 효과가 없습니다(단, 아래 Linux 레거시 렌더러 예외 참고). 원하는 글꼴이 실제로 적용되었는지 확인하려면 `Screen('TextFont')`를 다시 호출해 확인합니다.
- **FTGL 텍스트 렌더러 주의사항**: FTGL 글꼴 렌더러를 사용하는 경우, 실제로 텍스트를 한 번 그리기 전까지는 `Screen('TextFont')`가 사용자가 설정한 값을 그대로 되돌려(echo) 보여 줍니다. 텍스트를 그린 뒤에 다시 `Screen('TextFont')`를 호출해야 실제 사용 중인 글꼴 패밀리 이름이 정확히 반환됩니다(관련 예제: `FontDemo`).
  - 원문 그대로: `until you you've drawn some text`
  - **[역주]** 원문에 `"you"`가 중복 표기된 오타(`"you you've"`)가 있습니다.

## 운영체제별 참고 사항

- **OSX(현 macOS) 특수 글꼴**: 일부 특수 글꼴은 글꼴 번호로 지정하거나, 정확한 글꼴 패밀리 이름과 `textStyle`을 동시에 지정해야만 선택할 수 있습니다. 이러한 특수한 경우를 지원하기 위해 글꼴 이름과 함께 선택 인자 `textStyle`을 전달할 수 있습니다.
  - 원문 그대로: `To support those snow flakes you can specify the optional 'textStyle' argument together with the font name.`
  - **[역주]** 원문에 고유·특수한 예외 대상을 뜻하는 구어 표현 `"snowflakes"`가 띄어쓰기된 `"snow flakes"`로 표기되어 있습니다.
- **Linux 및 OSX의 FontConfig 지정자**:
  - 일반 글꼴 이름을 전달하면 PTB가 해당 이름·크기·스타일 조건에 가장 가까운 사용 가능 글꼴을 선택합니다.
  - 또는 `fontName`을 하이픈(`'-'`)으로 시작해 다양한 속성을 인코딩한 전체 **FontConfig** 글꼴 지정자 문자열을 전달할 수 있습니다.
  - Linux에서는 셸 명령 `fc-list`로 사용 가능한 모든 글꼴을 조회할 수 있습니다.
- **Linux 렌더러별 엄격도 차이**:
  - **레거시 텍스트 렌더러**: 존재하지 않는 글꼴을 요청하면 `DrawText` 호출 시 오류 메시지와 함께 실패합니다.
  - **기본 FTGL 텍스트 렌더러**: 글꼴 선택이 관대하게 동작하며, 텍스트를 그린 뒤 `Screen('TextFont')`를 호출하면 실제로 선택된 글꼴 패밀리 이름을 반환합니다.

## 원문 미확인 사항

- 운영체제(Windows, macOS, Linux)별 `DefaultFontName` 초기 기본 글꼴 이름: `미확인`
- MS-Windows·Linux(또는 FTGL 렌더러)에서 `oldFontNumber`로 반환되는 구체적 숫자값: `미확인`
- `textStyle` 인자의 유효 플래그 목록 및 비트 값(본 원문에는 수치 미기재; `Screen('TextStyle')` 참고 필요): `미확인`
- 공식 문서 `See also` 관련 함수 목록(원문 공란): `미확인`

## 관련 함수

- `미확인` (공식 원문 `See also` 항목 공란; 본문에 `Screen('Preference', 'DefaultFontName')`, `FontDemo`, `DrawText` 언급)
