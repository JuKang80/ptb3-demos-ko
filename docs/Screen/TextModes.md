# Screen('TextModes') — 허용되는 텍스트 모드 이름 목록 조회

> 📘 원문 번역본: [Screen('TextModes') — 원문 충실 번역](../../docs-full-ko/Screen/TextModes.md)

`Screen('TextMode')`에서 사용할 수 있는 텍스트 모드 이름 목록을 문자열 셀 배열 `textModes`로 반환합니다.

## 자주 쓰는 예시

```matlab
textModes = Screen('TextModes');     % 허용되는 텍스트 모드 이름 목록 조회
disp(textModes);                     % 모드 이름 목록 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| (없음) | 추가 인자 없이 호출합니다. | — |

반환값 `textModes`는 `Screen('TextMode')`에 전달할 수 있는 텍스트 모드 이름들을 담은 문자열 셀 배열입니다.

## 주의할 점

- 기본 텍스트 렌더러 `1`(Apple CoreText)을 사용하는 macOS 환경을 제외하면 어떤 텍스트 모드도 지원하지 않습니다.
- 미지원 환경에서는 `Screen('TextMode')`로 어떤 모드를 설정하더라도 경고 없이 조용히 무시되며 아무 효과가 없습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-TextModes](https://psychtoolbox.org/docs/Screen-TextModes) · 확인: 2026-12-26 · 관련: [TextMode](TextMode.md)</sub>
