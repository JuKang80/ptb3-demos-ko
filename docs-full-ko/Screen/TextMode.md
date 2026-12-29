# Screen('TextMode') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-TextMode
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('TextMode') — 텍스트 그리기 모드 조회 및 설정 (macOS CoreText 전용)](../../docs/Screen/TextMode.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
oldCopyMode=Screen('TextMode', windowPtr [,textMode]);
```

지정한 창의 텍스트 모드를 설정하거나 조회합니다. 이 함수는 현재 기본 텍스트 렌더러 `1`을 사용하는 OSX 이외의 시스템에서는 전혀 아무런 효과가 없습니다. 이 함수를 사용하면 코드의 이식성이 떨어지며, 추후 OSX에서 Apple CoreText 렌더러를 제거하기로 결정할 경우 향후 호환성도 보장되지 않을 수 있습니다. 지원되지 않는 시스템에서는 여기서 지정한 모든 설정이 조용히 무시됩니다.

### 관련 항목 (See also)

[TextModes](TextModes.md)
