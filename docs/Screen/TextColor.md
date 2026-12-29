# Screen('TextColor') — 텍스트 색상 조회 및 설정

> 📘 원문 번역본: [Screen('TextColor') — 원문 충실 번역](../../docs-full-ko/Screen/TextColor.md)

지정한 창 `windowPtr`의 텍스트 색상을 조회하거나 설정하고, 이전 텍스트 색상 `oldTextColor`를 반환합니다.

## 자주 쓰는 예시

```matlab
oldTextColor = Screen('TextColor', window);         % 현재 텍스트 색상 조회
Screen('TextColor', window, [255 255 255]);         % 텍스트 색상을 흰색으로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 텍스트 색상을 조회·설정할 대상 창 핸들 | 생략 불가 |
| `colorVector` | 새로 설정할 텍스트 색상 벡터 | 현재 텍스트 색상만 조회 |

## 주의할 점

- `colorVector`를 생략하면 현재 창에 설정된 텍스트 색상을 변경하지 않고 `oldTextColor`로 조회만 수행합니다.
- 색상을 임시로 바꿨다가 복원하려면 반환값 `oldTextColor`를 저장해 두고 나중에 다시 전달합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-TextColor](https://psychtoolbox.org/docs/Screen-TextColor) · 확인: 2026-12-23 · 관련: [DrawText](DrawText.md), [TextBackgroundColor](TextBackgroundColor.md), [TextFont](TextFont.md), [TextSize](TextSize.md)</sub>
