# Screen('TextFont') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-TextFont
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('TextFont') — 텍스트 글꼴 조회 및 설정](../../docs/Screen/TextFont.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[oldFontName,oldFontNumber,oldTextStyle]=Screen('TextFont', windowPtr [,fontNameOrNumber][,textStyle]);
```

이 창에서 이후에 텍스트를 그릴 때 사용할 글꼴(font)을 조회하거나 설정합니다.

현재 글꼴이 무엇인지 조회하거나, 원하는 글꼴을 번호 또는 이름(예: `'Helvetica'`)으로 지정할 수 있습니다. 글꼴 번호는 Mac마다 일관되지 않으며 MS-Windows와 Linux에서는 지원되지 않고 조용히 무시되므로, 신뢰성과 이식성을 위해 글꼴 이름을 사용하세요. 글꼴 번호는 주로 구형 OS-9 Psychtoolbox 버전과의 하위 호환성을 위해 제공됩니다.

글꼴 이름은 최대 255자 길이의 문자열(예: `'Helvetica'`)이거나 최대 255자 길이의 문자열 하나를 담은 리스트(예: `{'Helvetica'}`)일 수 있습니다. 기본 글꼴은 운영체제에 따라 다르며 가독성이 좋은 글꼴이 선택됩니다. `Screen('Preference', 'DefaultFontName')`을 호출하여 기본 글꼴을 조회하고 변경할 수 있습니다.

존재하지 않는 글꼴을 요청해도 괜찮으며, 이 경우 아무런 효과가 없습니다. 요청한 글꼴이 실제로 적용되었는지 확인하려면 `TextFont`를 다시 호출해 보세요. 다만 FTGL 글꼴 렌더러를 사용하는 경우, 실제로 텍스트를 한 번 그리기 전까지는 `Screen('TextFont')`가 사용자가 설정한 값을 그대로 되돌려 주기만 하며, 텍스트를 그린 뒤에야 `Screen('TextFont')`가 실제 사용 중인 글꼴 패밀리 이름을 정확히 반환합니다. `FontDemo`를 참고하세요.

OSX에는 글꼴 번호로 지정하거나 정확한 글꼴 패밀리 이름과 텍스트 스타일을 동시에 지정해야만 선택할 수 있는 특이한 글꼴들이 일부 있습니다. 이러한 예외적인 글꼴들을 지원하기 위해 글꼴 이름과 함께 선택적 `'textStyle'` 인자를 지정할 수 있습니다.

Linux(및 일반적으로 OSX)에서는 글꼴 이름을 제공하여 PTB가 해당 이름·크기·스타일 요구 사항에 가장 가깝게 일치하는 사용 가능한 글꼴을 선택하도록 하거나, `fontName`을 하이픈 `'-'`으로 시작하고 그 뒤에 온갖 속성을 인코딩한 전체 FontConfig 글꼴 지정 문자열을 붙여 전달할 수 있습니다. Linux의 `fc-list` 명령을 사용하면 사용 가능한 모든 글꼴을 조회할 수 있습니다.

선택된 텍스트 렌더러에 따라 Linux는 전달된 글꼴에 까다롭게 반응할 수 있습니다. 레거시 텍스트 렌더러에서 존재하지 않는 글꼴을 요청하면 `DrawText` 명령이 오류 메시지와 함께 실패합니다. 반면 Linux의 기본 FTGL 텍스트 렌더러에서는 글꼴 선택이 관대하게 처리됩니다. 텍스트를 그린 뒤에 `Screen('TextFont')`를 호출하면 실제로 선택된 글꼴의 패밀리 이름을 반환합니다.

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
