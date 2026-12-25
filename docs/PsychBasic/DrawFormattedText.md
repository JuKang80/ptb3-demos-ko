# DrawFormattedText

- **원문 URL**: https://psychtoolbox.org/docs/DrawFormattedText
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `DrawFormattedText` 문서 전체 요약·재구성 (호출 시그니처, 줄바꿈 및 정렬 옵션, 양쪽 정렬 실험적 기능과 `ptb_drawformattedtext_padthresh`, `wrapat`·반전·줄 간격·오른쪽-왼쪽 쓰기·`winRect`, 클리핑 제어 전역 변수 `ptb_drawformattedtext_disableClipping`, 반환값 `nx`/`ny`/`textbounds`/`wordbounds`). 단, `flipHorizontal`·`flipVertical`·`righttoleft` 생략 시 기본값과 `sy=='center'`의 `winRect` 연동 세부 동작 등은 원문 미기재(`미확인`).

## 개요

`DrawFormattedText`는 Psychtoolbox 창(`win`)에 기본 서식이 적용된 문자열(`tstring`)을 그리는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/DrawFormattedText.m`)

```matlab
[nx, ny, textbounds, wordbounds] = DrawFormattedText(win, tstring [, sx][, sy][, color][, wrapat][, flipHorizontal][, flipVertical][, vSpacing][, righttoleft][, winRect])
```

- **근사 계산 주의**: 이 함수가 수행하는 모든 텍스트 서식 배치와 반환하는 경계 사각형(bounding box) 정보는 근사치(approximative)이며, 문자열·글꼴·글꼴 설정·인자 조합에 따라 부정확할 수 있습니다.
- **단일 줄 vs 여러 줄**: 중앙 정렬과 경계 사각형 계산은 한 줄 텍스트에서 가장 잘 동작하며, 여러 줄 텍스트에서는 세로 중앙 정렬이 다소 어긋날 수 있습니다.
- **줄바꿈 처리**: `tstring` 안에 개행 문자(`\n`)가 있으면 줄바꿈(linefeed)과 캐리지 리턴(carriage return)이 수행되어 문자열이 여러 줄로 나뉩니다.

## 입력 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `win` | (필수) | 텍스트를 그릴 대상 Psychtoolbox 창 핸들 |
| `tstring` | (필수) | 출력할 문자열 (`\n`으로 줄바꿈 가능) |
| `sx` | `0` (생략 시) | 텍스트 왼쪽 경계의 x 좌표(픽셀) 또는 가로 정렬 문자열 (`'left'`, `'center'`, `'right'`, `'wrapat'`, `'justifytomax'`, `'centerblock'`) |
| `sy` | 창 상단 부근 (생략 시) | 첫 줄 텍스트 기준선(baseline)의 세로 픽셀 위치 또는 `'center'` |
| `color` | 이전 텍스트 그리기 명령의 현재 색상 (생략 시) | 텍스트 색상 (색상 인덱스, `[r g b]` 3원소, 또는 `[r g b a]` 4원소) |
| `wrapat` | `미확인` (선택) | 지정 시 `wrapat` 글자를 초과하는 문자열을 약 `wrapat` 글자 단위로 자동 줄바꿈 (`WrapString` 호출) |
| `flipHorizontal` | `미확인` (선택) | `1`로 설정하면 텍스트를 좌우 반전 |
| `flipVertical` | `미확인` (선택) | `1`로 설정하면 텍스트를 상하 반전(upside down) |
| `vSpacing` | `1` (선택) | 줄 간격(line spacing) |
| `righttoleft` | `미확인` (선택) | `1`로 설정하면 오른쪽에서 왼쪽으로 읽는 문자 체계(right-to-left) 방향으로 그리도록 요청 |
| `winRect` | 대상 창 전체 사각형 (생략 시) | 텍스트를 배치·정렬할 기준 사각형 `[left top right bottom]` |

### 가로 정렬 (`sx`) 및 실험적 양쪽 정렬

- **수치 지정 / 생략**: 생략하면 x 좌표 `0`에서 시작하며, 숫자를 주면 창 내 지정한 x 위치에서 시작합니다.
- **`'left'` / `'center'` / `'right'`**: 각 줄을 대상 창 또는 `winRect`(지정 시)의 왼쪽 경계, 가로 중앙, 오른쪽 경계에 맞춰 정렬합니다.
- **`'centerblock'`**: `'center'`처럼 각 줄을 개별 중앙 정렬하지 않고, 여러 줄 텍스트 전체를 왼쪽 정렬 상태로 두되 블록에서 가장 긴 줄이 대상 창 또는 `winRect`의 가로 중앙에 오도록 블록 전체를 수평 이동합니다.
- **`'wrapat'` / `'justifytomax'` (실험적 기능)**:
  - 각 줄의 시작을 왼쪽 경계에 맞추고, 끝을 지정한 `wrapat` 열 수(`'wrapat'`) 또는 문자열 내 가장 넓은 줄의 너비(`'justifytomax'`)에 맞춰 모든 줄의 너비가 대략 균일해 보이도록 단어 사이 공백 폭을 조정합니다.
  - 실험적(experimental) 옵션으로 간주되며 반전되지 않은(non-flipped) 단순 텍스트에서만 동작하고, 그마저도 결과가 좋지 않을 수 있습니다. 따라서 호출 코드에서 줄 길이를 비슷하게 나누는 등의 보조 없이 의존하지 말아야 합니다.
  - 원문 그대로 전역 변수 `ptb_drawformattedtext_padthresh`를 설정할 수 있으며 기본값은 `0.333`입니다(`"It defaults to 0.333 ie., doesn’t justify text lines if the text lines are more than 33% shorter than the reference line."`). 즉 기준 줄보다 `33%` 이상 짧은 줄은 양쪽 정렬하지 않습니다.
  - **[역주]** 원문에 표준 약어 `i.e.,` 대신 앞 쉼표와 첫 마침표가 빠진 `"ie.,"`가 사용되었습니다(후반부 `wordbounds` 설명의 `"ie."`도 동일).

### 줄바꿈(`wrapat`)·방향(`righttoleft`)·기준 영역(`winRect`) 세부 사항

- **`sy == 'center'`**: 전체 텍스트를 창 세로 중앙 부근에 배치합니다.
- **`wrapat`**: 내부적으로 `WrapString` 함수(`help WrapString` 참고)를 호출해 긴 문자열을 개행 문자로 분리합니다. 비-ASCII 문자열(예: UTF-8 인코딩 `uint8` 문자열)에서는 모든 시스템에서 안정적으로 동작하지 않을 수 있습니다.
- **`righttoleft`**: 원문 그대로 오른쪽에서 왼쪽으로 읽는 문자 체계에 대해 `1`로 설정해 그리기 방향을 요청합니다(`"e.g., for scripts which read right to left"`).
- **`winRect`**: 원문 그대로 텍스트가 중앙 정렬·배치될 `[left top right bottom]` 사각형을 지정할 수 있게 하며, 기본값으로 전체 `'win'dow`의 사각형이 사용됩니다(`"allows to specify ... the whole 'win'dow is used."`).
- **[역주]** 원문에 다음과 같은 표기·문법 특이점이 있습니다: (1) `righttoleft` 설명 문장 끝의 마침표(`.`)가 누락되었습니다. (2) `winRect` 및 클리핑 설명에 목적어가 빠진 `"allows to specify"` / `"allows to draw"` 구문이 쓰였습니다(`allows you to ...` 또는 동명사형이 자연스럽습니다). (3) 창 인자명 `win`을 강조하려는 의도로 `'win'dow`라는 비표준 표기가 사용되었습니다.

## 클리핑 제어 (`ptb_drawformattedtext_disableClipping`)

`DrawFormattedText`는 기본적으로 클리핑(clipping)을 사용해 대상 창이나 `winRect` 밖에 완전히 벗어난 줄은 그리지 않고 생략합니다. 이를 통해 여러 화면 높이의 다중 페이지 텍스트도 큰 속도 저하 없이 그릴 수 있습니다.

- **클리핑 비활성화**: 특수 텍스트·글꼴·크기·서식에서 클리핑이 레이아웃을 방해할 경우 전역 변수를 선언해 끌 수 있습니다.
  ```matlab
  global ptb_drawformattedtext_disableClipping;
  ptb_drawformattedtext_disableClipping = 1;
  ```
- **`textbounds` 요청 시 자동 비활성화**: 선택적 3번째 반환 인자 `textbounds`를 요청하면 전체 텍스트를 포괄하는 경계 사각형을 정확히 계산하기 위해 클리핑이 자동으로 비활성화됩니다.
- **클리핑 강제**: `ptb_drawformattedtext_disableClipping = -1;`을 설정하면 클리핑을 강제할 수 있으나, 이 경우 계산된 경계 사각형은 현재 보이는(클리핑되지 않은) 텍스트 영역만 반영합니다.

## 반환값

| 반환값 | 설명 |
|---|---|
| `nx`, `ny` | 텍스트 그리기 커서의 새 위치 `(nx, ny)`. 그려진 문자열 아래에 후속 문자열을 이어 붙일 때 새 시작 위치로 사용 가능 |
| `textbounds` | 그려진 문자열의 근사 경계 사각형. 글꼴·스타일·OS·설정에 따라 부정확할 수 있음 |
| `wordbounds` | 호출 측에서 받을 경우 단어별 경계 사각형을 담은 `n x 4` 행렬 반환 |

- **`wordbounds` 세부 동작**: 원문 그대로 `a n-by-4 matrix`를 반환하며 각 행은 `[left,top,right,bottom]` 형식의 단어 경계 사각형입니다(1행 = 1번째 단어, 2행 = 2번째 단어, …). 공백 문자(white-space)는 단어를 구분하는 데만 쓰이고 경계 계산에 포함되지 않으며, 연속 단어는 `strtok(tstring)`으로 정의됩니다.
- **제약**: `flipHorizontal` 또는 `flipVertical`이 요청된 경우에는 단어별 경계 사각형(`wordbounds`)이 동작하지 않습니다.
- **[역주]** 원문의 `"returns a n-by-4 matrix"`는 발음상 모음으로 시작하는 `n` 앞에 부정관사 `a`가 쓰였습니다(`an n-by-4 matrix`가 맞습니다). 또한 `"2nd word, … white-space characters delimit..."`에서 말줄임표 뒤 새 문장이 소문자로 이어진 문장 부호 오류가 있습니다.

## 원문 미확인 사항

- `flipHorizontal`, `flipVertical`, `righttoleft` 인자를 생략했을 때의 정확한 기본값(`0` 여부): `미확인`
- `sy == 'center'`를 `winRect`와 함께 지정했을 때 `winRect` 기준으로 세로 중앙 정렬되는지 여부(원문은 `sx` 설명과 달리 `sy` 설명에 창(`window`)만 언급): `미확인`
- `wrapat` 생략 시 기본 동작의 내부 기본값(예: `[]` 또는 `inf`): `미확인`

## 관련 함수 및 데모

- `WrapString`, `DrawFormattedTextDemo`
