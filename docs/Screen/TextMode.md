# Screen('TextMode') — 텍스트 그리기 모드 조회 및 설정 (macOS CoreText 전용)

> 📘 원문 번역본: [Screen('TextMode') — 원문 충실 번역](../../docs-full-ko/Screen/TextMode.md)

지정한 창 `windowPtr`의 텍스트 모드를 설정하거나 조회하고 이전 모드 `oldCopyMode`를 반환합니다.

## 자주 쓰는 예시

```matlab
oldTextMode = Screen('TextMode', window);            % 현재 텍스트 모드 조회
allowedModes = Screen('TextModes');                  % 허용되는 텍스트 모드 목록 확인
Screen('TextMode', window, allowedModes{1});         % 텍스트 모드 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 텍스트 모드를 설정·조회할 대상 창 핸들 | 생략 불가 |
| `textMode` | 새로 적용할 텍스트 모드 값 (`Screen('TextModes')`에서 허용 목록 확인) | 현재 텍스트 모드만 조회 |

## 주의할 점

- 기본 텍스트 렌더러 `1`(Apple CoreText)을 사용하는 macOS 외의 시스템에서는 전혀 효과가 없으며, 설정한 값이 경고 없이 조용히 무시됩니다.
- 크로스 플랫폼 이식성이 떨어지고, 향후 macOS에서 Apple CoreText 렌더러가 제거되면 호환성이 유지되지 않을 수 있으므로 일반 실험 스크립트에서는 사용을 피합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-TextMode](https://psychtoolbox.org/docs/Screen-TextMode) · 확인: 2026-12-24 · 관련: [TextModes](TextModes.md), [DrawText](DrawText.md)</sub>
