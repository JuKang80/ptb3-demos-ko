# Screen('TextSize') — 텍스트 글꼴 크기 조회 및 설정

> 📘 원문 번역본: [Screen('TextSize') — 원문 충실 번역](../../docs-full-ko/Screen/TextSize.md)

지정한 창 `windowPtr`에서 이후 텍스트를 그릴 때 사용할 글꼴 크기를 조회하거나 설정하고, 이전 크기 `oldTextSize`를 반환합니다.

## 자주 쓰는 예시

```matlab
oldTextSize = Screen('TextSize', window);     % 현재 텍스트 크기 조회
Screen('TextSize', window, 36);               % 텍스트 크기를 36으로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 텍스트 크기를 조회·설정할 대상 창 핸들 | 생략 불가 |
| `textSize` | 새로 설정할 텍스트 크기 | 현재 텍스트 크기만 조회 |

## 주의할 점

- 별도로 지정하지 않았을 때의 초기 기본 텍스트 크기는 운영체제에 따라 다릅니다.
- 새로 열리는 창에 일괄 적용될 기본 글꼴 크기를 바꾸려면 `Screen('Preference', 'DefaultFontSize', fontSize)`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-TextSize](https://psychtoolbox.org/docs/Screen-TextSize) · 확인: 2026-12-23 · 관련: [DrawText](DrawText.md), [TextFont](TextFont.md), [TextStyle](TextStyle.md), [Preference](Preference.md)</sub>
