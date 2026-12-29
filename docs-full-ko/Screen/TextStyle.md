# Screen('TextStyle') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-TextStyle
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('TextStyle') — 텍스트 글꼴 스타일 조회 및 설정](../../docs/Screen/TextStyle.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
oldStyle=Screen('TextStyle', windowPtr [,style]);
```

이 창에서 이후에 텍스트를 그릴 때 사용할 글꼴 스타일을 조회하거나 설정합니다. `style`에 유용한 값은 다음과 같으며, 비트 OR 연산으로 조합할 수 있습니다. 운영체제와 텍스트 렌더러에 따라 이 플래그 중 일부만 적용됩니다. 모든 시스템에서 모든 설정값이 허용되지만, 일부 시스템에서는 특정 플래그가 조용히 무시됩니다.

- `0` = normal (보통)
- `1` = bold (굵게)
- `2` = italic (기울임꼴)
- `4` = underline (밑줄)
- `8` = outline (윤곽선)
- `32` = condense (좁게)
- `64` = extend (넓게)

모든 시스템의 기본 플러그인 텍스트 렌더러에서는 모든 스타일이 지원됩니다. 보통(normal), 굵게(bold), 기울임꼴(italic) 스타일은 모든 시스템별 렌더러에서 지원됩니다. 밑줄(underline)은 OSX와 Windows에서 지원됩니다. 윤곽선(outline)은 Linux에서 지원됩니다. 좁게(condense)와 넓게(extend)는 Linux와 OSX에서 지원됩니다.

`Screen('Preference', 'DefaultFontStyle')`를 호출하여 새 창의 기본 글꼴 스타일을 지정할 수 있습니다. 초기 기본 글꼴 스타일은 운영체제에 따라 다릅니다.

모든 글꼴이 모든 스타일 설정을 지원하는 것은 아닙니다. 현재 선택된 글꼴에서 지원되지 않는 설정은 조용히 무시됩니다.

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
