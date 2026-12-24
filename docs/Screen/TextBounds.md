# Screen('TextBounds')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-TextBounds
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('TextBounds')` 문서 전체 요약·재구성 (텍스트 경계 사각형·오프셋·높이·수평 전진 폭 반환, 고품질 vs 저품질 텍스트 렌더러의 디센더 처리 차이, `DrawText` 도움말 참조 안내). 단, 선택 인자 `x`·`y`·`yPositionIsBaseline`·`swapTextDirection`의 기본값과 세부 동작, `normBoundsRect`/`offsetBoundsRect`의 구체적 원소 좌표 규격, `textHeight`·`xAdvance`의 명시적 단위 및 미지원 렌더러 목록은 원문 미기재(`미확인`).

## 개요

`Screen('TextBounds')`는 지정한 창(`windowPtr`)과 문자열(`text`)을 받아 해당 텍스트의 픽셀 단위 경계 사각형(bounding box) 및 부가 치수 정보를 계산해 반환합니다.

```matlab
[normBoundsRect, offsetBoundsRect, textHeight, xAdvance] = Screen('TextBounds', windowPtr, text [,x] [,y] [,yPositionIsBaseline] [,swapTextDirection]);
```

## 인자 및 반환값

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 텍스트 크기를 계산할 대상 창 핸들 |
| `text` | (필수) | 크기를 측정할 텍스트 문자열 |
| `x`, `y`, `yPositionIsBaseline`, `swapTextDirection` | `미확인` (`Screen('DrawText')` 참조) | 추가 선택 인자 (허용되는 문자열 형식과 함께 `Screen('DrawText')` 도움말 참조 안내) |
| `normBoundsRect` | — | 텍스트 크기를 픽셀 단위로 정의하는 사각형 |
| `offsetBoundsRect` | — | 현재 텍스트 그리기 커서 위치에 텍스트가 그려진다고 가정했을 때, 원점(origin)으로부터의 텍스트 경계 오프셋 |
| `textHeight` | — | (선택) 현재 텍스트 문자열의 높이. 현재 텍스트 렌더러가 지원하지 않으면 `0`을 반환할 수 있음 |
| `xAdvance` | — | (선택) 텍스트 문자열을 그린 뒤의 수평 전진 폭(horizontal advance). 현재 텍스트 렌더러가 지원하지 않으면 `0`을 반환할 수 있음 |

- **[역주]** `normBoundsRect` 설명 원문이 `"Return in 'normBoundsRect' a rect ..."`로 되어 있어 바로 앞(`Accepts ...`)·뒤(`Returns ...`) 문장과 달리 3인칭 단수 `-s`가 빠져 있습니다(`Returns`가 맞음).
- **[역주]** `textHeight`와 `xAdvance` 설명 원문 역시 각각 `'"textHeight" optionally return height ...'`, `'"xAdvance" optionally return horizontal advance ...'`로 단수 주어 뒤에 3인칭 단수 `-s`가 빠져 있습니다(`optionally returns`가 맞음).

## 텍스트 렌더러별 경계 사각형 정확도

- **기본 고품질 텍스트 렌더러**: 완벽한 경계 사각형(perfect bounding box)을 반환하는 것은 기본 고품질 텍스트 렌더러뿐입니다.
- **저품질·고속 텍스트 렌더러 (Windows / Linux)**: 선택적으로 사용할 수 있는 Windows·Linux의 저품질·고속 렌더러는 디센더(descender, 기준선 아래로 내려가는 글자 부분)를 고려하지 않으므로, 디센더가 반환된 경계 사각형 바깥으로 벗어납니다.

## 원문 미확인 사항

- `x`, `y`, `yPositionIsBaseline`, `swapTextDirection`의 기본값 및 세부 동작(본 원문에서는 `Screen('DrawText')` 도움말 참조만 안내): `미확인`
- `normBoundsRect`의 정규화 원점 좌표(예: `[0 0 width height]` 여부) 및 `offsetBoundsRect`의 기준 원점 정의: `미확인`
- `x`, `y` 인자를 전달했을 때 현재 텍스트 그리기 커서 위치가 갱신되는지 여부 및 다중 행 문자열 처리: `미확인`
- `textHeight`와 `xAdvance`의 명시적 측정 단위(픽셀 여부) 및 `0`을 반환하는 구체적 렌더러 백엔드 목록: `미확인`

## 관련 함수

- `DrawText`, `TextSize`, `TextFont`, `TextStyle`, `TextColor`, `TextBackgroundColor`
