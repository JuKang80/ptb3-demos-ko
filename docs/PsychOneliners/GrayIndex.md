# GrayIndex — 현재 화면의 회색 색상값 조회

> 📘 원문 번역본: [GrayIndex — 원문 충실 번역](../../docs-full-ko/PsychOneliners/GrayIndex.md)

`0`(검은색)부터 `1`(흰색) 사이의 반사율 비율(`reflectance`)에 해당하는 표준 색상표(CLUT) 기준 회색 값을 반환합니다.

## 자주 쓰는 예시

```matlab
midGray = GrayIndex(window);
darkGray = GrayIndex(window, 0.3);
Screen('FillRect', window, darkGray);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtrOrScreenNumber` | 화면 번호 또는 온스크린 창 핸들 | 필수 |
| `reflectance` | `0`(검은색)~`1`(흰색) 사이의 회색 비율 | `0.5` |

## 주의할 점

- **디스플레이 감마(gamma) 보정이 적용되지 않으므로** 간단한 텍스트·기본 도형용 회색에만 사용하고, 정밀 휘도 보정이 필요한 자극 이미지에는 `Screen('LoadNormalizedGammaTable')` 등 감마 보정 절차를 사용합니다.
- 검은색과 흰색 기준값은 `BlackIndex`, `WhiteIndex`로 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/GrayIndex](https://psychtoolbox.org/docs/GrayIndex) · 확인: 2026-12-26 · 관련: [BlackIndex](BlackIndex.md), [WhiteIndex](WhiteIndex.md), [PsychDefaultSetup](PsychDefaultSetup.md), [LoadNormalizedGammaTable](../Screen/LoadNormalizedGammaTable.md)</sub>
