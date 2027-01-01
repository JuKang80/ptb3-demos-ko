# WhiteIndex — 현재 화면의 흰색 색상값 조회

> 📘 원문 번역본: [WhiteIndex — 원문 충실 번역](../../docs-full-ko/PsychOneliners/WhiteIndex.md)

지정한 화면 또는 온스크린 창의 표준 색상표(CLUT)를 기준으로 흰색에 해당하는 강도값(색상값)을 반환합니다.

## 자주 쓰는 예시

```matlab
screenNumber = max(Screen('Screens'));
white = WhiteIndex(screenNumber);
Screen('FillRect', window, white);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtrOrScreenNumber` | 화면 번호 또는 온스크린 창 핸들 | 필수 |

## 주의할 점

- 일반 8비트 모드에서는 `255`, `PsychDefaultSetup(2)` 등 정규화 색상 범위에서는 `1`을 반환합니다.
- **오프스크린 창(offscreen window)이나 텍스처(texture) 핸들에서는 동작하지 않으므로** 반드시 화면 번호 또는 온스크린 창 핸들만 전달합니다.

---
<sub>출처: [psychtoolbox.org/docs/WhiteIndex](https://psychtoolbox.org/docs/WhiteIndex) · 확인: 2026-12-26 · 관련: [BlackIndex](BlackIndex.md), [GrayIndex](GrayIndex.md), [PsychDefaultSetup](PsychDefaultSetup.md), [OpenWindow](../Screen/OpenWindow.md)</sub>
