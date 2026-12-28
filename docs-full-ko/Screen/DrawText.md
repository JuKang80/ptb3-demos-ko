# Screen('DrawText') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-DrawText
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('DrawText') — 창에 단일 줄 텍스트 그리기](../../docs/Screen/DrawText.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[newX,newY,textHeight]=Screen('DrawText', windowPtr, text [,x] [,y] [,color] [,backgroundColor] [,yPositionIsBaseline] [,swapTextDirection]);
```

텍스트를 그립니다. `"text"`에는 유니코드(Unicode) 문자(예: 중국어 등)를 포함할 수 있습니다.

표준 MATLAB/Octave `char()` 텍스트 문자열은 `Screen`의 현재 문자 인코딩 설정에 따라 해석됩니다. 기본적으로 이는 사용자 계정의 언어 설정에서 선택된 `"system default locale"`입니다. `Screen('Preference', 'TextEncodingLocale', newencoding);` 호출을 통해 언제든 인코딩을 변경할 수 있습니다. 예를 들어 UTF-8 멀티바이트 문자 인코딩을 사용하려면 `Screen('Preference','TextEncodingLocale','UTF-8');`을 호출합니다.

비-ASCII 텍스트 문자열을 다루면서 MATLAB이나 Octave가 문자열을 임의로 건드리지 않도록 확실히 하려면, 이 함수에 전달하기 전에 `uint8()` 자료형으로 변환하십시오.

유니코드 문자가 포함된 문자열을 직접 전달하려면, 예를 들어 `mytext = double(myunicodetext);`와 같이 텍스트를 `double` 행렬로 변환한 뒤 그 `double` 행렬을 이 함수에 전달하십시오. `Screen`은 모든 `double` 숫자를 유니코드 코드 포인트(code point)로 직접 해석합니다.

기본 고품질 텍스트 렌더러를 선택하면 모든 운영체제에서 유니코드 텍스트 그리기가 지원됩니다. 물론 모든 글꼴이 모든 유니코드 문자를 포함하는 것은 아니므로, 그리려는 유니코드 문자 집합이 포함된 텍스트 글꼴을 선택해야 합니다.

다음의 선택적 매개변수로 그려지는 텍스트의 위치와 색상을 제어할 수 있습니다.

`"x"`, `"y"`: 텍스트 펜의 시작 위치를 정의합니다. 기본값은 이전 텍스트 그리기 명령 이후의 펜 위치이며, 시작 시에는 `(0, 0)`입니다. `"color"`는 텍스트를 그릴 때 사용하는 CLUT 인덱스(스칼라, `[r g b]` 3원소 벡터 또는 `[r g b a]` 4원소 벡터)이며, 시작 시 기본값은 검정색입니다.

`"backgroundColor"`: 텍스트 뒤쪽 배경 영역의 색상입니다. 기본적으로 텍스트는 창에 저장된 기존 이미지 내용 위에 투명하게 그려집니다. 텍스트 배경 그리기를 사용하려면 명시적으로 `backgroundColor`를 지정해야 하며, 필요에 따라 `Screen('Preference', 'TextAlphaBlending', 1);` 및 `Screen('BlendFunction', ...)`으로 사용자 정의 알파 블렌딩을 활성화해야 합니다. 배경과 텍스트가 표시되는 모습은 운영체제와 텍스트 렌더러에 따라 다를 수 있으며 아예 지원되지 않을 수도 있으므로, 이 기능에 의존하지 않는 것이 좋습니다.

`"yPositionIsBaseline"`: 지정하면 텍스트 배치에 대한 전역 환경설정(preference)을 재정의합니다. 기본값은 꺼짐(off)입니다. `1`로 설정하면 `"y"` 펜 시작 위치가 그려지는 텍스트의 기준선(baseline)을 정의하고, 그렇지 않으면 그려지는 텍스트의 상단(top)을 정의합니다. 구버전 PTB는 `1`을 설정했을 때와 동일한 동작을 보였으나, 아쉽게도 초기 Psychtoolbox-3 버전에서 이 동작이 재현되지 않았기 때문에 현재는 새로운 동작을 기본값으로 유지하고 있습니다.

`"swapTextDirection"`: 지정하여 `1`로 설정하면 텍스트 방향이 기본 왼쪽-오른쪽(left-to-right)에서 오른쪽-왼쪽(right-to-left)으로 반전됩니다. 예를 들어 히브리어(Hebrew)처럼 오른쪽에서 왼쪽으로 쓰는 문자를 처리할 때 사용합니다.

`"newX"`, `"newY"`: 선택적으로 최종 펜 위치를 반환합니다.

`"textHeight"`: 선택적으로 현재 텍스트 문자열의 높이를 반환합니다. 현재 텍스트 렌더러가 이를 지원하지 않으면 `0`을 반환할 수 있습니다.

참고로 `Screen('Preference', ...);`에는 알파 블렌딩 및 안티앨리어싱 모드 설정 등 텍스트 그리기에 영향을 주는 여러 유용한 텍스트 환경설정이 제공됩니다.

선택 가능한 텍스트 렌더러: `Screen('Preference', 'TextRenderer', Type);` 명령을 사용하면 서로 다른 특성을 가진 텍스트 렌더링 엔진 중 하나를 선택할 수 있습니다.

- `Type 0`은 레거시(legacy) OS 전용 텍스트 렌더러입니다. Linux에서는 유니코드나 텍스트 안티앨리어싱을 전혀 지원하지 않지만 빠른 저품질 OpenGL 디스플레이 리스트(display list) 렌더러로 구현되어 있습니다. MS-Windows에서는 현재 GDI 기반 렌더러입니다. OSX에서는 현재 Apple의 CoreText 텍스트 렌더러를 선택하며, 속도는 느리지만 안티앨리어싱·유니코드 등의 기능을 지원합니다. 일반적으로 `Type 0` 레거시 렌더러는 사용하지 않는 것이 좋습니다. 이 렌더러는 구형 실험 스크립트와의 하위 호환성을 위해 제공되며, 개발팀이 통제할 수 없는 사정으로 향후 Psychtoolbox 버전에서 완전히 제거될 수 있습니다.
- `Type 1`은 고품질 렌더러입니다. 유니코드, 안티앨리어싱을 비롯한 여러 유용한 기능을 지원합니다. 이는 외부 플러그인에서 로드되는 렌더러로, OpenGL 환경에서 빠르고 고품질의 텍스트 그리기를 수행하기 위해 FTGL을 기반으로 합니다.

이 함수는 텍스트 레이아웃 기능을 제공하지 않습니다. 가운데 정렬 텍스트 출력이나 줄바꿈 같은 기본적인 텍스트 레이아웃 지원이 필요하면 상위 수준 함수인 `DrawFormattedText()`를 사용하십시오.

### 관련 항목 (See also)

`TextBounds`, `TextSize`, `TextFont`, `TextStyle`, `TextColor`, `TextBackgroundColor`, `Preference`
