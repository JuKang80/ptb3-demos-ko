# DrawHighQualityUnicodeTextDemo — 고품질 유니코드 텍스트 그리기 데모

> 📘 원문 번역본: [DrawHighQualityUnicodeTextDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/DrawHighQualityUnicodeTextDemo.md)

고품질 안티앨리어싱 텍스트와 유니코드(Unicode)로 인코딩된 일본어 텍스트를 화면에 출력하는 방법을 보여 주는 데모입니다.

## 자주 쓰는 예시

```matlab
DrawHighQualityUnicodeTextDemo;    % 고품질 안티앨리어싱·유니코드 텍스트 출력 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 입력 인자 없이 실행되는 데모 스크립트 | — |

## 주의할 점

- macOS에는 일본어 폰트가 기본 설치되어 바로 동작하지만, Windows에서는 동아시아 폰트 지원 키트가 설치되어 있지 않으면 일본어 문자가 네모 상자로 표시될 수 있습니다(설치 후 `Courier New` 등으로 정상 표시).
- macOS의 `Screen('Preference', 'TextRenderer', mode)` 설정은 `0`·`1`(Apple ATSU, 레이아웃 방식 차이, 기본값 `1`)과 `2`(크로스플랫폼 텍스트 렌더링 플러그인, 호환성·성능 우수)를 지원하며, 자세한 내용은 `help DrawTextPlugin`을 참고합니다.
- 구버전 MATLAB 호환을 위해 유니코드 문자열을 코드에 직접 포함해 두었으며, 파일 위치는 `Psychtoolbox/PsychDemos/DrawHighQualityUnicodeTextDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DrawHighQualityUnicodeTextDemo](https://psychtoolbox.org/docs/DrawHighQualityUnicodeTextDemo) · 확인: 2026-12-26 · 관련: [DrawFormattedTextDemo](DrawFormattedTextDemo.md), [DrawSomeTextDemo](DrawSomeTextDemo.md), [DrawText](../Screen/DrawText.md)</sub>
