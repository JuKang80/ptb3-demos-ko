# Screen('TextBackgroundColor') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-TextBackgroundColor
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('TextBackgroundColor') — 텍스트 배경색 조회 및 설정](../../docs/Screen/TextBackgroundColor.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
oldTextBackgroundColor=Screen('TextBackgroundColor', windowPtr [,colorVector]);
```

지정한 창의 텍스트 배경색을 조회하거나 설정합니다.

배경색의 기본값은 `[0,0,0,0]`, 즉 완전히 투명한 검정색입니다. 이는 배경이 보이지 않음을 의미합니다. 배경이 그려지도록 하려면 최소한 0이 아닌 알파(alpha) 값을 지정해야 합니다. 일부 텍스트 렌더러(예: Apple OSX 레거시 텍스트 렌더러 `0`)에서는 텍스트 배경이 그려지도록 `Screen('Preference', 'TextAlphaBlending', 1);`을 호출하여 사용자 제어 텍스트 알파 블렌딩(alpha-blending)도 함께 활성화해야 합니다. 텍스트가 서브픽셀 안티앨리어싱(sub-pixel anti-aliasing)으로 그려지기를 원한다면, 일부 렌더러에서는 알파 값이 `255`이거나 선택된 색상 모드의 최대값인 불투명한 텍스트 배경색을 설정해야 합니다.

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
