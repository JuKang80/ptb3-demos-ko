# Screen('TextBounds') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-TextBounds
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('TextBounds') — 텍스트 픽셀 경계 사각형 및 치수 계산](../../docs/Screen/TextBounds.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[normBoundsRect, offsetBoundsRect, textHeight, xAdvance] = Screen('TextBounds', windowPtr, text [,x] [,y] [,yPositionIsBaseline] [,swapTextDirection]);
```

창 포인터와 `'text'` 문자열을 입력으로 받습니다. `'normBoundsRect'`로 텍스트의 크기를 픽셀 단위로 정의하는 사각형(rect)을 반환합니다. `'offsetBoundsRect'`로는 텍스트가 현재 텍스트 그리기 커서 위치에 그려진다고 가정할 때 원점으로부터 텍스트 경계의 오프셋을 반환합니다. 기본 고화질 텍스트 렌더러만이 완벽한 경계 상자(bounding box)를 반환합니다. Windows와 Linux에서 선택적으로 사용할 수 있는 저화질 고속 렌더러는 디센더(descender, 기준선 아래로 내려오는 글자 부분)가 있는 문자를 고려하지 않은 경계 상자를 반환하므로, 디센더가 반환된 상자 바깥에 놓이게 됩니다.

`"textHeight"`는 선택적으로 현재 텍스트 문자열의 높이를 반환합니다. 현재 텍스트 렌더러가 이를 지원하지 않는 경우 `0`을 반환할 수 있습니다.

`"xAdvance"`는 선택적으로 텍스트 문자열을 그린 뒤의 수평 전진 폭(horizontal advance)을 반환합니다. 현재 텍스트 렌더러가 이를 지원하지 않는 경우 `0`을 반환할 수 있습니다.

허용되는 텍스트 문자열 형식과 모든 추가 매개변수에 대한 정보는 `Screen('DrawText')`의 도움말을 참고하세요.

### 관련 항목 (See also)

[DrawText](DrawText.md), [TextSize](TextSize.md), [TextFont](TextFont.md), [TextStyle](TextStyle.md), [TextColor](TextColor.md), [TextBackgroundColor](TextBackgroundColor.md)
