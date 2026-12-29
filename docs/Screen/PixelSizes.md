# Screen('PixelSizes') — 지원 가능한 픽셀 색 깊이 목록 조회

> 📘 원문 번역본: [Screen('PixelSizes') — 원문 충실 번역](../../docs-full-ko/Screen/PixelSizes.md)

지정한 화면의 현재 가로·세로 해상도에서 사용할 수 있는 모든 픽셀 색 깊이(`pixelSizes`, 비트 단위) 목록을 반환합니다.

## 자주 쓰는 예시

```matlab
screenNumber = max(Screen('Screens'));
availableDepths = Screen('PixelSizes', screenNumber);  % 현재 해상도에서 지원되는 색 깊이(bpp) 목록 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtrOrScreenNumber` | 지원 가능한 색 깊이 목록을 조회할 창 핸들 또는 화면 번호 | 생략 불가 |

## 주의할 점

- 반환되는 `pixelSizes`는 픽셀의 공간 크기가 아니라 단일 픽셀의 색 깊이(`bpp`, bits per pixel) 목록입니다.
- 현재 화면의 너비·높이 설정을 기준으로 조회하므로, 해상도를 변경하면 사용 가능한 색 깊이 목록도 달라질 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-PixelSizes](https://psychtoolbox.org/docs/Screen-PixelSizes) · 확인: 2026-12-24 · 관련: [PixelSize](PixelSize.md), [Resolution](Resolution.md), [Resolutions](Resolutions.md)</sub>
