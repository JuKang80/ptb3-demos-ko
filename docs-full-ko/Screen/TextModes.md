# Screen('TextModes') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-TextModes
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('TextModes') — 허용되는 텍스트 모드 이름 목록 조회](../../docs/Screen/TextModes.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
textModes = Screen('TextModes');
```

`Screen('TextMode')`에서 허용되는 텍스트 모드 이름들을 문자열 셀 배열(cell array)로 반환합니다.

현재 Psychtoolbox에서는 기본 텍스트 렌더러 `1`(즉, Apple CoreText 렌더러)을 사용하는 OSX를 제외하면 이러한 모드 중 어느 것도 지원되지 않으므로, 어떤 `'TextMode'`를 설정하더라도 조용히 무시되며 아무런 효과가 없다는 점에 유의하세요.

### 관련 항목 (See also)

[TextMode](TextMode.md)
