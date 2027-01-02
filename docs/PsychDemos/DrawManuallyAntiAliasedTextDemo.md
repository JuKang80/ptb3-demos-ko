# DrawManuallyAntiAliasedTextDemo — 셰이더 기반 수동 안티앨리어싱 텍스트 데모

> 📘 원문 번역본: [DrawManuallyAntiAliasedTextDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/DrawManuallyAntiAliasedTextDemo.md)

운영체제 내장 텍스트 안티앨리어싱을 쓸 수 없는 특수 환경에서 텍스트를 직접 부드럽게 그리는 데모입니다. 텍스트를 안티앨리어싱 없이 크게 오프스크린 창에 그린 뒤, Alpha 블렌딩·쌍선형 텍스처 필터링·GLSL 가우시안 블러 셰이더를 적용해 50% 크기로 축소해 화면에 표시합니다.

## 자주 쓰는 예시

```matlab
DrawManuallyAntiAliasedTextDemo;       % 기본 글자 크기(96)로 수동 안티앨리어싱 텍스트 표시
DrawManuallyAntiAliasedTextDemo(128);  % 글자 크기 128로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `textSize` | 오프스크린 창에 렌더링할 텍스트 크기 (픽셀) | `96` |

## 주의할 점

- GLSL 셰이더 기반 가우시안 블러를 사용하므로 셰이더를 지원하는 최신 그래픽 카드가 필요합니다.
- 운영체제 내장 안티앨리어싱보다 효율은 낮으므로 OS 기본 안티앨리어싱을 사용할 수 없을 때의 대안 기법으로 활용합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/DrawManuallyAntiAliasedTextDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DrawManuallyAntiAliasedTextDemo](https://psychtoolbox.org/docs/DrawManuallyAntiAliasedTextDemo) · 확인: 2026-12-26 · 관련: [DrawHighQualityUnicodeTextDemo](DrawHighQualityUnicodeTextDemo.md), [DrawText](../Screen/DrawText.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
