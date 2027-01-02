# DrawingIntoTexturesTest — Texture 대상 직접 그리기 테스트

> 📘 원문 번역본: [DrawingIntoTexturesTest — 원문 충실 번역](../../docs-full-ko/PsychTests/DrawingIntoTexturesTest.md)

Texture를 오프스크린 창처럼 취급해 그 위에 텍스트 등 그래픽을 직접 그릴 수 있는지 검증하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
DrawingIntoTexturesTest;     % 기본 정수 정밀도 Texture 대상 그리기 테스트
DrawingIntoTexturesTest(1);  % 이미징 파이프라인 활성화 후 부동소수점 정밀도까지 테스트
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `imagingmode` | `0`이면 기본 경로(8비트 정수 Texture)만 테스트, 양수면 이미징 파이프라인(`kPsychNeedFastBackingStore`)을 켜고 부동소수점 Texture 정밀도까지 테스트 | `0` |

## 주의할 점

- 채널 수 1~4(회색조, 회색조+Alpha, RGB, RGBA) Texture에 `DrawFormattedText`로 텍스트를 직접 그린 뒤 화면에 표시하며, 키를 누를 때마다 다음 조합으로 넘어갑니다.
- 공식 웹사이트 단독 페이지는 아직 작성되지 않은 상태(`MissingDocs`)입니다. 파일 위치는 `Psychtoolbox/PsychTests/DrawingIntoTexturesTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DrawingIntoTexturesTest](https://psychtoolbox.org/docs/DrawingIntoTexturesTest) (단독 페이지 MissingDocs) · 확인: 2026-12-25 · 관련: [MakeTexture](../Screen/MakeTexture.md), [DrawTexture](../Screen/DrawTexture.md), [OpenOffscreenWindow](../Screen/OpenOffscreenWindow.md), [CopyWindowTest](CopyWindowTest.md)</sub>
