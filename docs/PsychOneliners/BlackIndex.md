# BlackIndex — 현재 화면의 검은색 색상값 조회

> 📘 원문 번역본: [BlackIndex — 원문 충실 번역](../../docs-full-ko/PsychOneliners/BlackIndex.md)

지정한 화면 또는 온스크린 창의 표준 색상표(CLUT)를 기준으로 검은색에 해당하는 색상값을 반환합니다.

## 자주 쓰는 예시

```matlab
screenNumber = max(Screen('Screens'));
black = BlackIndex(screenNumber);
Screen('FillRect', window, black);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtrOrScreenNumber` | 화면 번호 또는 온스크린 창 핸들 | 필수 |

## 주의할 점

- 일반적인 8비트 또는 정규화(`0.0`~`1.0`) 색상 환경에서는 `0`을 반환합니다.
- `PsychDefaultSetup(2)` 등으로 색상 범위를 변경한 환경에서도 `WhiteIndex`, `GrayIndex`와 함께 사용하면 색상 범위 불일치를 방지할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/BlackIndex](https://psychtoolbox.org/docs/BlackIndex) · 확인: 2026-12-26 · 관련: [WhiteIndex](WhiteIndex.md), [GrayIndex](GrayIndex.md), [PsychDefaultSetup](PsychDefaultSetup.md), [OpenWindow](../Screen/OpenWindow.md)</sub>
