# Screen('DrawText') — 창에 단일 줄 텍스트 그리기

> 📘 원문 번역본: [Screen('DrawText') — 원문 충실 번역](../../docs-full-ko/Screen/DrawText.md)

지정한 창 위치에 문자열(유니코드 포함)을 그립니다. 줄바꿈·가운데 정렬 같은 레이아웃 기능은 없으므로 기본 텍스트 배치에는 `DrawFormattedText`를 사용합니다.

## 자주 쓰는 예시

```matlab
Screen('DrawText', window, 'Press Space to start', 100, 100, [255 255 255]);
[nextX, nextY, textHeight] = Screen('DrawText', window, double('실험을 시작합니다'), 100, 160, [255 255 255]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 텍스트를 그릴 대상 창 핸들 | 생략 불가 |
| `text` | 출력할 문자열 (`char`, `uint8`, 또는 유니코드 코드 포인트 `double` 배열) | 생략 불가 |
| `x`, `y` | 텍스트 펜 시작 좌표 | 직전 그리기 후 펜 위치 (초기 `(0, 0)`) |
| `color` | 스칼라, `[r g b]` 또는 `[r g b a]` 텍스트 색상 | 초기 검은색 (`black`) |
| `backgroundColor` | 텍스트 뒤 배경 영역 색상 | 투명 (배경 채우지 않음) |
| `yPositionIsBaseline` | `1`이면 `y`를 텍스트 기준선(baseline), 그 외에는 텍스트 상단(top)으로 해석 | 비활성 (상단 기준) |
| `swapTextDirection` | `1`이면 히브리어 등 우→좌(RTL) 문자 방향으로 반전 | 좌→우 (LTR) |

반환값 `[newX, newY, textHeight]`로 텍스트를 그린 뒤의 펜 위치와 문자열 높이(현재 렌더러 미지원 시 `0`)를 돌려줍니다.

## 주의할 점

- 한글 등 비-ASCII·유니코드 문자는 `double(unicodeText)`로 코드 포인트를 직접 넘기거나 `uint8` 변환·`Screen('Preference', 'TextEncodingLocale', 'UTF-8')`을 설정하며, 해당 문자를 포함한 글꼴을 반드시 선택해야 합니다.
- `backgroundColor`는 OS와 텍스트 렌더러에 따라 결과가 다르거나 아예 지원되지 않을 수 있으므로 의존하지 않습니다. 필요 시 `TextAlphaBlending` 환경설정과 `Screen('BlendFunction')`을 함께 확인합니다.
- `Screen('Preference', 'TextRenderer', Type)`는 기본값 `1`(FTGL 기반 고품질·유니코드·안티앨리어싱 지원)을 유지하고, 레거시 OS 렌더러(`0`)는 구형 스크립트 호환 목적 외에는 사용하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-DrawText](https://psychtoolbox.org/docs/Screen-DrawText) · 확인: 2026-12-22 · 관련: [DrawFormattedText](../PsychBasic/DrawFormattedText.md), [TextBounds](TextBounds.md), [TextSize](TextSize.md), [TextFont](TextFont.md), [TextStyle](TextStyle.md), [TextColor](TextColor.md), [TextBackgroundColor](TextBackgroundColor.md), [Preference](Preference.md)</sub>
