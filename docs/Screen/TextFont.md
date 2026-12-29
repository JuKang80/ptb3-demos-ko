# Screen('TextFont') — 텍스트 글꼴 조회 및 설정

> 📘 원문 번역본: [Screen('TextFont') — 원문 충실 번역](../../docs-full-ko/Screen/TextFont.md)

지정한 창 `windowPtr`에서 이후 텍스트를 그릴 때 사용할 글꼴을 조회하거나 설정하고, 이전 글꼴 정보 `[oldFontName, oldFontNumber, oldTextStyle]`을 반환합니다.

## 자주 쓰는 예시

```matlab
[oldFontName, oldFontNumber] = Screen('TextFont', window);      % 현재 글꼴 조회
Screen('TextFont', window, 'Helvetica');                        % 글꼴 이름으로 설정 (권장)
Screen('TextFont', window, 'Helvetica', 1);                     % 특수 글꼴 선택 시 스타일 동시 지정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 글꼴을 조회·설정할 대상 창 핸들 | 생략 불가 |
| `fontNameOrNumber` | 글꼴 이름(최대 255자 문자열 또는 단일 문자열 셀 배열, Linux·macOS에서는 `'-'`로 시작하는 FontConfig 지정자 지원) 또는 글꼴 번호 | 현재 글꼴 정보만 조회 |
| `textStyle` | macOS 일부 특수 글꼴 선택 시 글꼴 이름과 함께 지정하는 텍스트 스타일 | 현재 스타일 유지 |

## 주의할 점

- 글꼴 번호는 Mac 기기마다 일관되지 않고 Windows·Linux에서는 조용히 무시되므로 이식성을 위해 항상 글꼴 이름을 사용합니다. 새 창 기본 글꼴은 `Screen('Preference', 'DefaultFontName')`으로 조회·변경할 수 있습니다.
- 존재하지 않는 글꼴을 요청해도 오류 없이 무시됩니다(단, Linux 레거시 텍스트 렌더러는 `DrawText` 호출 시 오류를 발생시킵니다).
- 기본 FTGL 렌더러에서는 실제로 텍스트를 한 번 그리기 전까지 요청한 글꼴 이름을 그대로 되돌려 주므로, 실제 선택된 글꼴 패밀리를 확인하려면 텍스트를 그린 뒤 `Screen('TextFont')`를 다시 호출합니다(`FontDemo` 참고, Linux 사용 가능 글꼴 목록은 `fc-list`).

---
<sub>출처: [psychtoolbox.org/docs/Screen-TextFont](https://psychtoolbox.org/docs/Screen-TextFont) · 확인: 2026-12-23 · 관련: [DrawText](DrawText.md), [TextSize](TextSize.md), [TextStyle](TextStyle.md), [Preference](Preference.md), [FontDemo](../PsychDemos/FontDemo.md)</sub>
