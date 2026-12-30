# DrawFormattedText — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DrawFormattedText
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DrawFormattedText — 줄바꿈·정렬을 지원하는 서식 텍스트 그리기](../../docs/PsychBasic/DrawFormattedText.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
[nx, ny, textbounds, wordbounds] = DrawFormattedText(win, tstring [, sx][, sy][, color][, wrapat][, flipHorizontal][, flipVertical][, vSpacing][, righttoleft][, winRect])
```

Psychtoolbox 창 `'win'`에 텍스트 문자열 `'tstring'`을 그립니다. 기본적인 서식(formatting)을 지원합니다.

이 함수에서 수행하는 모든 텍스트 서식 지정과 반환되는 텍스트 경계 상자(bounding box) 정보는 근사치에 불과하며, 일부 텍스트 문자열·글꼴·글꼴 설정 및 매개변수 조합에서는 부정확할 수 있습니다. 텍스트 중앙 정렬과 경계 상자 계산은 한 줄 텍스트에서 가장 잘 동작하며, 여러 줄 텍스트에서는 세로 중앙 정렬이 약간 어긋날 수 있습니다.

텍스트 문자열 `'tstring'`에는 줄바꿈 문자 `'\n'`을 포함할 수 있습니다. 줄바꿈 문자 `'\n'`을 만날 때마다 줄 바꿈(linefeed)과 캐리지 리턴(carriage return)이 수행되어 텍스트 문자열이 여러 줄로 나뉩니다.

`'sx'`는 텍스트의 왼쪽 경계를 정의합니다. 생략하면 텍스트가 x 좌표 0에서 시작하고, 그렇지 않으면 창 내 지정된 위치 `'sx'`에서 시작합니다. `sx == 'left'`이면 텍스트의 각 줄이 대상 창 또는 지정된 `'winRect'`의 왼쪽 경계에 맞추어 왼쪽 정렬됩니다. `sx == 'center'`이면 텍스트의 각 줄이 창 또는 `'winRect'` 내에서 가로 중앙 정렬됩니다. `sx == 'right'`이면 텍스트의 각 줄이 대상 창 또는 `'winRect'`의 오른쪽 경계에 맞추어 오른쪽 정렬됩니다. `sx == 'wrapat'`과 `sx == 'justifytomax'` 옵션은 각 줄의 시작을 왼쪽 경계에 맞추고, 끝을 지정한 `'wrapat'` 열 수 또는 문자열에서 가장 긴 줄의 너비에 맞추어 모든 줄이 대략 균일한 너비로 보이도록 정렬을 시도합니다. 이는 각 줄의 단어 사이 공백 너비를 조절하여 줄 길이를 고르게 맞추는 방식으로 동작합니다. `sx == 'wrapat'`과 `sx == 'justifytomax'` 옵션은 실험적(experimental) 기능으로 간주됩니다. 반전되지 않은 단순 텍스트에서만 동작하며, 그 경우에도 제대로 동작하지 않을 수 있으므로 코드에서 텍스트를 비슷한 길이의 줄로 미리 나누는 등의 보조 처리 없이 결과에 의존하지 마세요. 양쪽 정렬 기능은 목표 텍스트 너비와의 차이가 `ptb_drawformattedtext_padthresh`를 초과하는 줄은 양쪽 정렬하지 않습니다. `ptb_drawformattedtext_padthresh`는 사용자가 설정할 수 있는 전역 변수이며, 기본값은 `0.333`입니다(즉 기준 줄보다 33% 이상 짧은 줄은 양쪽 정렬하지 않습니다). `sx == 'centerblock'`을 지정하면 `'center'`처럼 각 줄을 개별적으로 가로 중앙 정렬하지 않고, 여러 줄 텍스트 전체 블록을 대략 중앙에 배치합니다. 구체적으로는 모든 줄을 왼쪽 정렬로 시작한 뒤, 왼쪽 정렬된 블록에서 가장 긴 줄이 대상 창 또는 `'winRect'`의 가로 중앙에 오도록 블록 전체를 수평 이동합니다.

`'sy'`는 텍스트(의 첫 줄) 기준선(baseline)을 정의합니다. 생략하면 텍스트가 대략 창 상단 부근에서 시작하고, 그렇지 않으면 지정한 세로 픽셀 위치에서 시작합니다.

`sy == 'center'`이면 텍스트 전체가 창 내에서 대략 세로 중앙에 배치됩니다. `'color'`는 텍스트의 색상 값(색상 인덱스, `[r g b]` 3요소 벡터, 또는 `[r g b a]` 4요소 벡터)입니다. `color`를 생략하면 이전 텍스트 그리기 명령에서 사용한 현재 텍스트 색상이 유지됩니다. `'wrapat'`을 제공하면 `'wrapat'` 글자보다 긴 텍스트 문자열을 대략 `'wrapat'` 글자 길이의 줄바꿈 구분 문자열로 자동 분할합니다. 이 작업은 `WrapString` 함수를 호출하여 수행합니다(`'help WrapString'` 참고). `'wrapat'` 모드는 모든 시스템에서 UTF-8 인코딩 `uint8` 문자열 같은 비-ASCII 텍스트 문자열에 대해 안정적으로 동작하지 않을 수 있습니다.

선택적 플래그 `'flipHorizontal'`을 `1`로 설정하면 텍스트를 좌우로 반전(mirror horizontally)하고, 선택적 플래그 `'flipVertical'`을 `1`로 설정하면 텍스트를 상하로 반전(mirror vertically, 위아래 뒤집기)합니다.

선택적 인자 `'vSpacing'`은 줄 사이의 간격을 설정합니다. 기본값은 `1`입니다.

선택적 인자 `'righttoleft'`를 `1`로 설정하면 오른쪽에서 왼쪽으로 읽는 문자 체계 등을 위해 텍스트 문자열을 우→좌(right-to-left) 읽기 방향으로 그리도록 요청합니다.

선택적 인자 `'winRect'`를 사용하면 텍스트를 중앙 정렬·배치할 기준 사각형 `[left top right bottom]`을 지정할 수 있습니다. 기본값으로는 `'win'` 창 전체의 사각형이 사용됩니다.

이 함수는 기본적으로 클리핑(clipping)을 사용합니다. `'win'` 창 또는 선택적 `'winRect'` 바깥에 완전히 놓인 것으로 감지된 텍스트 줄은 그려지지 않고 잘려 나갑니다(clipped away). 이를 통해 여러 화면 높이에 걸친 다중 페이지 텍스트도 그리기 속도 손실을 크게 줄이면서 그릴 수 있습니다. 특수한 텍스트·글꼴·크기·서식에서 클리핑이 텍스트 레이아웃을 방해한다면 다음과 같이 전역 변수를 정의하고 설정하여 클리핑을 비활성화할 수 있습니다:

```matlab
global ptb_drawformattedtext_disableClipping;
ptb_drawformattedtext_disableClipping = 1;
```

선택적 세 번째 반환 매개변수 `'textbounds'`를 요청하는 경우에도 전체 텍스트를 포괄하는 경계 상자를 정확히 계산하기 위해 클리핑이 자동으로 비활성화됩니다. `ptb_drawformattedtext_disableClipping = -1;`로 설정하면 클리핑을 강제할 수 있지만, 이 경우 계산된 경계 상자는 현재 화면에 보이는(클리핑되지 않은) 텍스트 영역만 나타냅니다.

이 함수는 텍스트 그리기 커서의 새 위치 `(nx, ny)`와 그려진 문자열의 경계 사각형 `'textbounds'`를 반환합니다. `(nx, ny)`는 그려진 문자열 아래에 추가 텍스트 문자열을 이어 붙일 때 새 시작 위치로 사용할 수 있습니다. 이 경계 계산은 근사치이므로 다양한 설정에 따라 일부 운영체제와 글꼴·스타일에서는 잘못된 결과를 반환할 수 있습니다.

선택적 반환 인자 `'wordbounds'`는 호출하는 함수에서 변수에 할당할 경우 단어별 경계 상자를 담은 `n x 4` 행렬을 반환합니다. 각 행은 문자열 내 단어 하나의 경계 상자를 나타내는 `[left, top, right, bottom]` 사각형을 정의합니다(즉 1행 = 첫 번째 단어, 2행 = 두 번째 단어 등). 공백(white-space) 문자는 개별 단어를 구분하며 계산에 포함되지 않고, 연속된 단어들은 `strtok(tstring)` 함수로 정의됩니다. `flipHorizontal` 또는 `flipVertical`을 요청한 경우에는 단어별 경계 상자가 동작하지 않습니다.

사용 예시는 `DrawFormattedTextDemo`를 참고하세요.

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/DrawFormattedText.m`
