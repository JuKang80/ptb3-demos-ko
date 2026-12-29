# Screen('TextBackgroundColor') — 텍스트 배경색 조회 및 설정

> 📘 원문 번역본: [Screen('TextBackgroundColor') — 원문 충실 번역](../../docs-full-ko/Screen/TextBackgroundColor.md)

지정한 창 `windowPtr`에 텍스트를 그릴 때 사용하는 배경색을 조회하거나 설정하고, 이전 배경색 `oldTextBackgroundColor`를 반환합니다.

## 자주 쓰는 예시

```matlab
oldBgColor = Screen('TextBackgroundColor', window);             % 현재 텍스트 배경색 조회
Screen('TextBackgroundColor', window, [0 0 0 255]);             % 불투명 검정 텍스트 배경 설정
Screen('TextBackgroundColor', window, [255 255 0 128]);         % 반투명 노랑 텍스트 배경 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 텍스트 배경색을 조회·설정할 대상 창 핸들 | 생략 불가 |
| `colorVector` | 새로 적용할 텍스트 배경색 벡터 (창 초기 기본값 `[0, 0, 0, 0]` 완전 투명 검정) | 현재 텍스트 배경색만 조회 |

## 주의할 점

- 초기 기본값이 완전 투명 검정(`[0, 0, 0, 0]`)이므로 텍스트 배경을 화면에 표시하려면 알파(alpha) 값을 반드시 `0`이 아닌 값으로 지정해야 합니다.
- 일부 텍스트 렌더러(예: macOS 구형 렌더러 `0`)에서는 `Screen('Preference', 'TextAlphaBlending', 1)`을 함께 활성화해야 텍스트 배경이 그려집니다.
- 서브픽셀 안티앨리어싱(sub-pixel anti-aliasing)으로 텍스트를 그릴 때 일부 렌더러에서는 선택한 색상 모드의 최대 알파값(예: `255`)을 갖는 불투명 배경색이 필요합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-TextBackgroundColor](https://psychtoolbox.org/docs/Screen-TextBackgroundColor) · 확인: 2026-12-23 · 관련: [DrawText](DrawText.md), [TextColor](TextColor.md), [Preference](Preference.md)</sub>
