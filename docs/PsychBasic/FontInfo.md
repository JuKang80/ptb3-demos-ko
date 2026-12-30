# FontInfo — 설치된 시스템 폰트 정보 조회 (OS X 전용)

> 📘 원문 번역본: [FontInfo — 원문 충실 번역](../../docs-full-ko/PsychBasic/FontInfo.md)

컴퓨터에 설치된 텍스트 폰트 개수, 폰트별 속성 구조체 배열, 명령 버전 정보를 조회합니다.

## 자주 쓰는 예시

```matlab
fontCount = FontInfo('NumFonts');               % 설치된 폰트 개수 조회
fontList = FontInfo('Fonts');                   % 폰트 정보 구조체 배열 조회
fontCmdVersion = FontInfo('Version');           % FontInfo 버전 정보 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `command` | 조회할 하위 명령 (`'NumFonts'`: 폰트 개수, `'Fonts'`: 폰트 정보 구조체 배열, `'Version'`: 버전 정보) | 생략 불가 |

## 주의할 점

- OS X 전용 함수이며 OS 9, Windows, Linux에서는 제공되지 않습니다.
- 폰트 번호는 재부팅이나 폰트 설치·삭제에 따라 달라지므로 스크립트에 번호를 하드코딩하지 말고 폰트 이름을 `Screen('TextFont')`에 직접 넘기거나 `FontInfo('Fonts')` 결과에서 이름으로 검색합니다.
- 폰트 파일에 따라 반환 구조체의 일부 필드(특히 `verticalMetrics`, `horizontalMetrics`)가 비어 있거나 생략될 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/FontInfo](https://psychtoolbox.org/docs/FontInfo) · 확인: 2026-12-25 · 관련: [DrawText](../Screen/DrawText.md), [TextFont](../Screen/TextFont.md)</sub>
