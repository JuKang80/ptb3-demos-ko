# Screen('TextStyle') — 텍스트 글꼴 스타일 조회 및 설정

> 📘 원문 번역본: [Screen('TextStyle') — 원문 충실 번역](../../docs-full-ko/Screen/TextStyle.md)

지정한 창 `windowPtr`에서 이후 텍스트를 그릴 때 적용할 글꼴 스타일(굵게·기울임·밑줄 등)을 조회하거나 설정하고, 이전 스타일 값 `oldStyle`을 반환합니다.

## 자주 쓰는 예시

```matlab
oldStyle = Screen('TextStyle', window);            % 현재 텍스트 스타일 조회
Screen('TextStyle', window, 1);                    % 굵게(bold) 설정
Screen('TextStyle', window, bitor(1, 2));          % 굵게 + 기울임꼴(italic) 조합
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 텍스트 스타일을 조회·설정할 대상 창 핸들 | 생략 불가 |
| `style` | 적용할 스타일 비트 플래그 (`0`=일반, `1`=굵게, `2`=기울임, `4`=밑줄, `8`=외곽선, `32`=좁게, `64`=넓게; 비트 OR로 조합 가능) | 현재 텍스트 스타일만 조회 |

## 주의할 점

- 기본 플러그인 텍스트 렌더러는 모든 운영체제에서 전체 스타일을 지원하지만, OS 전용 텍스트 렌더러는 일부만 지원합니다(`normal`·`bold`·`italic`은 공통, `underline`은 macOS·Windows, `outline`은 Linux, `condense`·`extend`는 Linux·macOS).
- 현재 선택된 글꼴이나 렌더러가 지원하지 않는 스타일 플래그는 오류 없이 조용히 무시됩니다.
- 초기 기본 스타일은 운영체제마다 다르며, 새 창에 일괄 적용할 기본 스타일은 `Screen('Preference', 'DefaultFontStyle')`로 지정합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-TextStyle](https://psychtoolbox.org/docs/Screen-TextStyle) · 확인: 2026-12-23 · 관련: [DrawText](DrawText.md), [TextFont](TextFont.md), [TextSize](TextSize.md), [Preference](Preference.md)</sub>
